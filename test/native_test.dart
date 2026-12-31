// The C layer on its own, native and in a browser: Jolt initialises, and worlds,
// bodies, joints, characters, ragdolls and vehicles can be torn down in
// any order. Ported from
// just_physics_engine's Box2D teardown cases: a hot restart finalizes
// everything at once, in whatever order the GC finds it, so a world can go
// before its own bodies. If one of these regresses the test runner crashes
// rather than failing.

import 'dart:math' as math;

import 'package:test/test.dart';
import 'package:just_jolt/ffi.dart';
import 'package:just_jolt/memory.dart';

const _dt = 1 / 60;

int _world(Arena arena, {List<int>? masks}) {
  final s = arena<JJ_WorldSettings>();
  s.ref.gravity[1] = 9.81; // +Y is down.
  for (var i = 0; i < 16; i++) {
    s.ref.collides[i] = masks != null && i < masks.length ? masks[i] : 0xFFFF;
  }
  return jj_world_create(s);
}

Pointer<JPH_Shape> _boxShape(Arena arena, double h) {
  final half = arena<JPH_Vec3>();
  half.ref
    ..x = h
    ..y = h
    ..z = h;
  final settings = JPH_BoxShapeSettings_Create(half, 0.05);
  final shape = JPH_BoxShapeSettings_CreateShape(settings).cast<JPH_Shape>();
  JPH_ShapeSettings_Destroy(settings.cast());
  return shape;
}

int _body(
  Arena arena,
  int world,
  Pointer<JPH_Shape> shape, {
  double x = 0,
  double y = 0,
  double z = 0,
  int motion = JJ_MOTION_DYNAMIC,
}) {
  final s = arena<JJ_BodySettings>();
  s.ref
    ..position[0] = x
    ..position[1] = y
    ..position[2] = z
    ..rotation[3] = 1
    ..motionType = motion
    ..friction = 0.5
    ..gravityFactor = 1
    ..allowSleeping = true;
  return jj_body_create(world, shape, s);
}

int _hinge(Arena arena, int world, int a, int b) {
  final s = arena<JJ_JointSettings>();
  s.ref
    ..kind = JJ_JOINT_HINGE
    ..axis[1] = 1
    ..normal[0] = 1;
  return jj_joint_create(world, a, b, s);
}

int _character(Arena arena, int world) {
  final s = arena<JJ_CharacterSettings>();
  s.ref
    ..radius = 0.3
    ..halfHeight = 0.6
    ..up[1] = -1
    ..maxSlopeAngle = 0.87
    ..mass = 70
    ..maxStrength = 100
    ..innerBody = true;
  final p = arena<Float>(3);
  return jj_character_create(world, s, p);
}

/// Three 0.2 m boxes along +X, 0.25 m apart, at height [y].
int _ragdoll(Arena arena, int world, {double y = 0}) {
  final shape = _boxShape(arena, 0.1);
  final parts = arena<JJ_RagdollPart>(3);
  for (var i = 0; i < 3; i++) {
    final p = parts[i];
    p
      ..parent = i - 1
      ..shape = shape
      ..position[0] = i * 0.25
      ..position[1] = y
      ..rotation[3] = 1
      ..pivot[0] = i * 0.25 - 0.125
      ..pivot[1] = y
      ..twistAxis[0] = 1
      ..planeAxis[1] = 1
      ..normalHalfCone = math.pi / 4
      ..planeHalfCone = math.pi / 4
      ..twistMin = -math.pi / 6
      ..twistMax = math.pi / 6;
  }
  final s = arena<JJ_RagdollSettings>();
  s.ref
    ..friction = 0.5
    ..gravityFactor = 1
    ..userData = 42;
  final ragdoll = jj_ragdoll_create(world, parts, 3, s);
  jj_shape_release(shape.cast()); // The parts keep their own references.
  return ragdoll;
}

List<double> _pose(Arena arena, int ragdoll) {
  final out = arena<Float>(21);
  expect(jj_ragdoll_read_pose(ragdoll, out, 3), 3);
  return [for (var i = 0; i < 21; i++) out[i]];
}

double _gap(List<double> pose, int a, int b) => math.sqrt(
  math.pow(pose[a * 7] - pose[b * 7], 2) +
      math.pow(pose[a * 7 + 1] - pose[b * 7 + 1], 2) +
      math.pow(pose[a * 7 + 2] - pose[b * 7 + 2], 2),
);

/// A ground of 200 m x 200 m whose top is at y = 0 (+Y is down).
int _ground(Arena arena, int world) {
  final half = arena<JPH_Vec3>();
  half.ref
    ..x = 100
    ..y = 0.5
    ..z = 100;
  final settings = JPH_BoxShapeSettings_Create(half, 0.05);
  final shape = JPH_BoxShapeSettings_CreateShape(settings).cast<JPH_Shape>();
  JPH_ShapeSettings_Destroy(settings.cast());
  final s = arena<JJ_BodySettings>();
  s.ref
    ..position[1] = 0.5
    ..rotation[3] = 1
    ..motionType = JJ_MOTION_STATIC
    ..friction = 1;
  final ground = jj_body_create(world, shape, s);
  jj_shape_release(shape.cast());
  return ground;
}

/// A 1200 kg car body, 1.8 x 0.5 x 4 m, its middle [height] m above the
/// ground.
int _carBody(
  Arena arena,
  int world, {
  int motion = JJ_MOTION_DYNAMIC,
  double height = 1,
}) {
  final half = arena<JPH_Vec3>();
  half.ref
    ..x = 0.9
    ..y = 0.25
    ..z = 2;
  final settings = JPH_BoxShapeSettings_Create(half, 0.05);
  final shape = JPH_BoxShapeSettings_CreateShape(settings).cast<JPH_Shape>();
  JPH_ShapeSettings_Destroy(settings.cast());
  final s = arena<JJ_BodySettings>();
  s.ref
    ..position[1] = -height
    ..rotation[3] = 1
    ..motionType = motion
    ..friction = 0.5
    ..gravityFactor = 1
    ..linearDamping = 0.05
    ..angularDamping = 0.05
    ..mass = 1200
    ..allowSleeping = true;
  final body = jj_body_create(world, shape, s);
  jj_shape_release(shape.cast());
  return body;
}

/// Four wheels on [body], front first; it faces -Z with -Y up, so its
/// right is -X.
int _vehicle(Arena arena, int body, {double comY = 0, double antiRoll = 1000}) {
  final s = arena<JJ_VehicleSettings>();
  s.ref
    ..up[1] = -1
    ..forward[2] = -1
    ..maxPitchRollAngle = 1
    ..centerOfMassOffset[1] = comY
    ..engineMaxTorque = 500
    ..engineMinRpm = 1000
    ..engineMaxRpm = 6000
    ..gearCount = 5
    ..reverseGearRatio = -2.9
    ..differentialRatio = 3.42
    ..antiRollStiffness = antiRoll
    ..wheelCount = 4;
  const ratios = [2.66, 1.78, 1.3, 1.0, 0.74];
  for (var g = 0; g < ratios.length; g++) {
    s.ref.gearRatios[g] = ratios[g];
  }
  for (var i = 0; i < 4; i++) {
    final front = i < 2;
    final left = i.isEven;
    final w = s.ref.wheels[i];
    w
      ..position[0] = left ? 0.9 : -0.9
      ..position[1] = 0
      ..position[2] = front ? -1.4 : 1.4
      ..suspensionMinLength = 0.3
      ..suspensionMaxLength = 0.5
      ..suspensionFrequency = 1.5
      ..suspensionDamping = 0.5
      ..radius = 0.35
      ..width = 0.25
      ..maxSteerAngle = front ? 0.6 : 0
      ..driven = !front
      ..maxBrakeTorque = 1500
      ..maxHandBrakeTorque = front ? 0 : 4000
      ..longitudinalGrip = 1
      ..lateralGrip = 1
      ..angularDamping = 0.2;
  }
  return jj_vehicle_create(body, s);
}

List<double> _place(Arena arena, int world, int body) {
  final ids = arena<Int64>()..value = body;
  final out = arena<Float>(JJ_TRANSFORM_FLOATS);
  jj_get_transforms(world, ids, 1, out);
  return [for (var i = 0; i < JJ_TRANSFORM_FLOATS; i++) out[i]];
}

void main() {
  setUpAll(() async => expect(await Jolt.load(), isNull));
  tearDown(jj_destroy_all);

  test('the library is Jolt 5.6.0 and initialises again safely', () {
    expect(jj_version(), 0x050600);
    expect(jj_init(-1), isTrue);
  });

  test('create, step and destroy', () {
    using((arena) {
      final world = _world(arena);
      expect(world, isNot(0));
      expect(jj_world_valid(world), isTrue);
      expect(jj_live_worlds(), 1);
      final shape = _boxShape(arena, 0.5);
      final body = _body(arena, world, shape, y: -3);
      jj_shape_release(shape.cast()); // The body keeps its own reference.
      expect(jj_body_valid(body), isTrue);
      expect(jj_world_body_count(world), 1);
      for (var i = 0; i < 30; i++) {
        expect(jj_world_step(world, _dt, 1), 0);
      }
      final ids = arena<Int64>()..value = body;
      final out = arena<Float>(JJ_TRANSFORM_FLOATS);
      expect(jj_get_transforms(world, ids, 1, out), 1);
      expect(out[1], greaterThan(-3), reason: 'fell, +Y down');
      expect(out[8], greaterThan(0), reason: 'falling velocity');
      expect(out[13], 1, reason: 'awake');
      jj_world_destroy(world);
      expect(jj_world_valid(world), isFalse);
      expect(jj_body_valid(body), isFalse);
      expect(jj_live_worlds(), 0);
    });
  });

  test('a handle of one kind is not another kind', () {
    using((arena) {
      final world = _world(arena);
      final shape = _boxShape(arena, 0.5);
      final a = _body(arena, world, shape);
      final b = _body(arena, world, shape, x: 2);
      final joint = _hinge(arena, world, a, b);
      final character = _character(arena, world);
      jj_shape_release(shape.cast());
      expect(jj_joint_valid(joint), isTrue);
      expect(jj_body_valid(joint), isFalse);
      expect(jj_character_valid(joint), isFalse);
      expect(jj_joint_valid(a), isFalse);
      expect(jj_character_valid(character), isTrue);
      expect(jj_body_valid(character), isFalse);
      expect(jj_world_valid(a), isFalse);
      expect(
        handleTag(a),
        jj_world_handle_tag(world),
        reason: 'body handles carry the tag',
      );
    });
  });

  group('teardown in any order', () {
    test('a world finalized before its bodies, joints and characters', () {
      using((arena) {
        final world = _world(arena);
        final shape = _boxShape(arena, 0.5);
        final bodies = [
          for (var i = 0; i < 8; i++) _body(arena, world, shape, x: i * 2.0),
        ];
        final joint = _hinge(arena, world, bodies[0], bodies[1]);
        final character = _character(arena, world);
        jj_world_step(world, _dt, 1);
        // The token a NativeFinalizer hands over is the handle.
        jj_world_finalize(Pointer.fromAddress(world));
        jj_joint_destroy(joint);
        jj_character_destroy(character);
        for (final b in bodies) {
          jj_body_destroy(b);
        }
        jj_shape_release(shape.cast()); // The shape outlives the world.
      });
    });

    test('bodies, joints and characters destroyed before their world', () {
      using((arena) {
        final world = _world(arena);
        final shape = _boxShape(arena, 0.5);
        final bodies = [
          for (var i = 0; i < 8; i++) _body(arena, world, shape, x: i * 2.0),
        ];
        jj_shape_release(shape.cast());
        final joint = _hinge(arena, world, bodies[0], bodies[1]);
        final character = _character(arena, world);
        jj_character_destroy(character);
        jj_joint_destroy(joint);
        for (final b in bodies) {
          jj_body_destroy(b);
        }
        expect(
          jj_world_body_count(world),
          0,
          reason: 'the inner body went too',
        );
        jj_world_destroy(world);
      });
    });

    test('everything destroyed twice', () {
      using((arena) {
        final world = _world(arena);
        final shape = _boxShape(arena, 0.5);
        final a = _body(arena, world, shape);
        final b = _body(arena, world, shape, x: 2);
        jj_shape_release(shape.cast());
        final joint = _hinge(arena, world, a, b);
        final character = _character(arena, world);
        jj_joint_destroy(joint);
        jj_joint_destroy(joint);
        jj_character_destroy(character);
        jj_character_destroy(character);
        jj_body_destroy(a);
        jj_body_destroy(a);
        jj_world_destroy(world);
        jj_world_destroy(world);
      });
    });

    test('a joint goes with one of its bodies', () {
      using((arena) {
        final world = _world(arena);
        final shape = _boxShape(arena, 0.5);
        final a = _body(arena, world, shape);
        final b = _body(arena, world, shape, x: 2);
        jj_shape_release(shape.cast());
        final joint = _hinge(arena, world, a, b);
        jj_body_destroy(a);
        expect(jj_joint_valid(joint), isFalse);
        jj_joint_destroy(joint);
        jj_world_step(world, _dt, 1);
        jj_world_destroy(world);
      });
    });

    test("a gone world's handles leave another world alone", () {
      using((arena) {
        final first = _world(arena);
        final second = _world(arena);
        final shape = _boxShape(arena, 0.5);
        final stale = _body(arena, first, shape);
        final live = _body(arena, second, shape);
        jj_shape_release(shape.cast());
        expect(
          handleId(stale),
          handleId(live),
          reason: 'the same BodyID in each world',
        );
        jj_world_finalize(Pointer.fromAddress(first));
        jj_body_destroy(stale);
        expect(jj_body_valid(live), isTrue);
        for (var i = 0; i < 10; i++) {
          jj_world_step(second, _dt, 1);
        }
        final ids = arena<Int64>()..value = live;
        final out = arena<Float>(JJ_TRANSFORM_FLOATS);
        jj_get_transforms(second, ids, 1, out);
        expect(out[1], greaterThan(0), reason: 'fell under gravity');
        // A body handle from another world reads as zeros.
        ids.value = stale;
        jj_get_transforms(second, ids, 1, out);
        expect(out[6], 0);
      });
    });

    test('a step, a query and a drain on a gone world do nothing', () {
      using((arena) {
        final world = _world(arena);
        final shape = _boxShape(arena, 0.5);
        _body(arena, world, shape);
        jj_world_destroy(world);
        expect(jj_world_step(world, _dt, 1), -1);
        final hits = arena<JJ_Hit>(4);
        final origin = arena<Float>(3);
        final dir = arena<Float>(3)..[1] = 10;
        expect(jj_raycast(world, origin, dir, 0xFFFF, 0, 0, hits, 4), 0);
        expect(
          jj_shape_cast(
            world,
            shape,
            arena<Float>(7)..[6] = 1,
            dir,
            0xFFFF,
            0,
            0,
            hits,
            4,
          ),
          0,
        );
        expect(jj_drain_events(world, arena<JJ_Event>(4), 4), 0);
        expect(
          jj_get_active_transforms(
            world,
            arena<Int64>(4),
            arena<Float>(4 * JJ_TRANSFORM_FLOATS),
            4,
          ),
          0,
        );
        jj_shape_release(shape.cast());
      });
    });

    test('200 worlds made and torn down, in both orders', () {
      using((arena) {
        final shape = _boxShape(arena, 0.5);
        for (var round = 0; round < 200; round++) {
          final world = _world(arena);
          final bodies = [
            for (var i = 0; i < 4; i++) _body(arena, world, shape, x: i * 2.0),
          ];
          final joint = _hinge(arena, world, bodies[0], bodies[1]);
          jj_world_step(world, _dt, 1);
          if (round.isEven) {
            jj_world_finalize(Pointer.fromAddress(world));
            jj_joint_destroy(joint);
            bodies.forEach(jj_body_destroy);
          } else {
            jj_joint_destroy(joint);
            bodies.forEach(jj_body_destroy);
            jj_world_destroy(world);
          }
        }
        jj_shape_release(shape.cast());
        expect(jj_live_worlds(), 0);
      });
    });

    test(
      'repeated hot restarts: destroy-all frees everything and old handles stay dead',
      () {
        using((arena) {
          final shape = _boxShape(arena, 0.5);
          var lastWorld = 0, lastBody = 0;
          for (var restart = 0; restart < 5; restart++) {
            final world = _world(arena);
            final body = _body(arena, world, shape);
            _character(arena, world);
            _hinge(arena, world, body, 0);
            jj_world_step(world, _dt, 1);
            expect(
              world,
              isNot(lastWorld),
              reason: 'a reused slot gets a new generation',
            );
            expect(jj_body_valid(lastBody), isFalse);
            jj_destroy_all();
            expect(jj_live_worlds(), 0);
            expect(jj_world_valid(world), isFalse);
            expect(jj_body_valid(body), isFalse);
            lastWorld = world;
            lastBody = body;
          }
          jj_shape_release(shape.cast());
        });
      },
    );
  });

  test('a new collision grid takes effect on bodies at rest', () {
    using((arena) {
      final world = _world(arena);
      final floorShape = _boxShape(arena, 1);
      final boxShape = _boxShape(arena, 0.25);
      final floor = _body(
        arena,
        world,
        floorShape,
        y: 2, // top at y = 1 (+Y down)
        motion: JJ_MOTION_STATIC,
      );
      jj_body_set_layer(floor, 1);
      final box = _body(arena, world, boxShape);
      jj_body_set_layer(box, 2);
      double yOf(int body) {
        final ids = arena<Int64>()..value = body;
        final out = arena<Float>(JJ_TRANSFORM_FLOATS);
        jj_get_transforms(world, ids, 1, out);
        return out[1];
      }

      void steps(int n) {
        for (var i = 0; i < n; i++) {
          jj_world_step(world, _dt, 1);
        }
      }

      steps(180);
      expect(yOf(box), closeTo(0.75, 0.05), reason: 'resting on the floor');

      // Layers 1 and 2 no longer collide: the box, asleep or not, falls.
      final grid = arena<Uint32>(16);
      for (var i = 0; i < 16; i++) {
        grid[i] = 0xFFFF;
      }
      grid[1] = 0xFFFF & ~(1 << 2);
      grid[2] = 0xFFFF & ~(1 << 1);
      jj_world_set_collision_grid(world, grid);
      steps(60);
      expect(yOf(box), greaterThan(2), reason: 'through the floor');

      // Back: a new box on layer 2 lands again.
      grid[1] = 0xFFFF;
      grid[2] = 0xFFFF;
      jj_world_set_collision_grid(world, grid);
      final second = _body(arena, world, boxShape, x: 0.5);
      jj_body_set_layer(second, 2);
      steps(120);
      expect(yOf(second), closeTo(0.75, 0.05));

      jj_world_set_collision_grid(0, grid); // no world: nothing
      jj_world_set_collision_grid(world, nullptr); // no grid: nothing
      jj_shape_release(floorShape.cast());
      jj_shape_release(boxShape.cast());
    });
  });

  test('debug lines are there only in the dev flavour', () {
    using((arena) {
      final world = _world(arena);
      // An empty world draws nothing; without the renderer the answer is -1.
      expect(
        jj_debug_lines(world, 0, nullptr, 0),
        jj_has_debug_renderer() ? 0 : -1,
      );
    });
  });

  group('ragdolls', () {
    test('it falls together, joined', () {
      using((arena) {
        final world = _world(arena);
        final ragdoll = _ragdoll(arena, world);
        expect(ragdoll, isNot(0));
        expect(jj_ragdoll_valid(ragdoll), isTrue);
        expect(jj_ragdoll_part_count(ragdoll), 3);
        expect(jj_world_ragdoll_count(world), 1);
        expect(jj_world_body_count(world), 3);
        // The middle part pushed: the ends must follow it.
        final push = arena<Float>(3)..[2] = 30;
        jj_ragdoll_add_impulse(ragdoll, 1, push);
        for (var i = 0; i < 60; i++) {
          jj_world_step(world, _dt, 1);
        }
        final pose = _pose(arena, ragdoll);
        expect(pose[1], greaterThan(4), reason: 'fell, +Y down');
        expect(pose[1 * 7 + 2], greaterThan(0.5), reason: 'pushed along +Z');
        expect(_gap(pose, 0, 1), closeTo(0.25, 0.03));
        expect(_gap(pose, 1, 2), closeTo(0.25, 0.03));
        // Its bodies are bodies, with handles of their own.
        final body = jj_ragdoll_body(ragdoll, 2);
        expect(jj_body_valid(body), isTrue);
        expect(jj_ragdoll_body(ragdoll, 3), 0);
        expect(jj_body_valid(ragdoll), isFalse);
        expect(jj_joint_valid(ragdoll), isFalse);
        expect(jj_ragdoll_valid(body), isFalse);
      });
    });

    test('a pose set is read back; a drive leads it to one', () {
      using((arena) {
        final world = _world(arena);
        final ragdoll = _ragdoll(arena, world);
        final pose = arena<Float>(21);
        for (var i = 0; i < 3; i++) {
          pose[i * 7] = 10 + i * 0.25;
          pose[i * 7 + 1] = -2;
          pose[i * 7 + 6] = 1;
        }
        jj_ragdoll_set_pose(ragdoll, pose, nullptr);
        final read = _pose(arena, ragdoll);
        expect(read[0], closeTo(10, 1e-5));
        expect(read[2 * 7 + 1], closeTo(-2, 1e-5));
        // Led to 1 m further along +X over a step.
        for (var i = 0; i < 3; i++) {
          pose[i * 7] += 1;
        }
        jj_ragdoll_drive(ragdoll, pose, _dt);
        jj_world_step(world, _dt, 1);
        final led = _pose(arena, ragdoll);
        expect(led[0], closeTo(11, 0.05));
      });
    });

    test('a part is never destroyed alone; it all goes with the ragdoll', () {
      using((arena) {
        final world = _world(arena);
        final ragdoll = _ragdoll(arena, world);
        final body = jj_ragdoll_body(ragdoll, 0);
        jj_body_destroy(body);
        expect(jj_body_valid(body), isTrue);
        jj_world_step(world, _dt, 1);
        jj_ragdoll_destroy(ragdoll);
        expect(jj_ragdoll_valid(ragdoll), isFalse);
        expect(jj_body_valid(body), isFalse);
        expect(jj_world_body_count(world), 0);
        expect(jj_world_ragdoll_count(world), 0);
        jj_ragdoll_destroy(ragdoll);
        jj_world_step(world, _dt, 1);
      });
    });

    test('a ragdoll goes with its world, in either order', () {
      using((arena) {
        final a = _world(arena);
        final first = _ragdoll(arena, a);
        jj_world_step(a, _dt, 1);
        jj_world_destroy(a);
        expect(jj_ragdoll_valid(first), isFalse);
        expect(jj_ragdoll_part_count(first), 0);
        jj_ragdoll_destroy(first);

        final b = _world(arena);
        final second = _ragdoll(arena, b);
        jj_ragdoll_destroy(second);
        jj_world_destroy(b);
        expect(jj_live_worlds(), 0);
      });
    });

    test('parts must follow their parents', () {
      using((arena) {
        final world = _world(arena);
        final shape = _boxShape(arena, 0.1);
        final parts = arena<JJ_RagdollPart>(2);
        parts[0]
          ..parent = 1
          ..shape = shape
          ..rotation[3] = 1;
        parts[1]
          ..parent = -1
          ..shape = shape
          ..rotation[3] = 1;
        final s = arena<JJ_RagdollSettings>();
        expect(jj_ragdoll_create(world, parts, 2, s), 0);
        jj_shape_release(shape.cast());
      });
    });
  });

  group('vehicles', () {
    test('it settles on its wheels and drives forward', () {
      using((arena) {
        final world = _world(arena);
        _ground(arena, world);
        final body = _carBody(arena, world);
        final vehicle = _vehicle(arena, body);
        expect(vehicle, isNot(0));
        expect(jj_vehicle_valid(vehicle), isTrue);
        expect(jj_vehicle_body(vehicle), body);
        expect(jj_vehicle_wheel_count(vehicle), 4);
        expect(jj_world_vehicle_count(world), 1);
        for (var i = 0; i < 90; i++) {
          jj_world_step(world, _dt, 1);
        }
        final state = arena<JJ_VehicleState>();
        final wheels = arena<JJ_WheelState>(4);
        expect(jj_vehicle_state(vehicle, state, wheels, 4), 4);
        expect(state.ref.wheelsOnGround, 4);
        for (var i = 0; i < 4; i++) {
          expect(wheels[i].hasContact, isTrue);
          expect(wheels[i].contactNormal[1], lessThan(-0.9), reason: 'up');
        }
        final start = _place(arena, world, body);
        expect(start[1], inInclusiveRange(-1.2, -0.3), reason: 'on its wheels');

        for (var i = 0; i < 180; i++) {
          jj_vehicle_set_input(vehicle, 1, 0, 0, 0);
          jj_world_step(world, _dt, 1);
        }
        jj_vehicle_state(vehicle, state, wheels, 4);
        expect(state.ref.forwardSpeed, greaterThan(5));
        expect(state.ref.gear, greaterThanOrEqualTo(1));
        expect(state.ref.rpm, greaterThan(1000));
        expect(wheels[2].angularVelocity, greaterThan(0), reason: 'rolling');
        final now = _place(arena, world, body);
        expect(now[2], lessThan(start[2] - 5), reason: 'forward is -Z');
        expect((now[0] - start[0]).abs(), lessThan(1), reason: 'straight');
      });
    });

    test('its wheels never stand on another vehicle', () {
      using((arena) {
        final world = _world(arena);
        _ground(arena, world);
        // A car, and another just above it: its wheels reach past the
        // lower car's roof, but a car is not road.
        final under = _carBody(arena, world);
        final below = _vehicle(arena, under);
        expect(below, isNot(0));
        final vehicle = _vehicle(arena, _carBody(arena, world, height: 2));
        final state = arena<JJ_VehicleState>();
        jj_world_step(world, _dt, 1);
        jj_vehicle_state(vehicle, state, nullptr, 0);
        expect(state.ref.wheelsOnGround, 0);

        // Its body alone, no longer a vehicle, is ground like any other.
        jj_vehicle_destroy(below);
        jj_world_step(world, _dt, 1);
        jj_vehicle_state(vehicle, state, nullptr, 0);
        expect(state.ref.wheelsOnGround, 4);
      });
    });

    test('steering right turns it to its right', () {
      using((arena) {
        final world = _world(arena);
        _ground(arena, world);
        final body = _carBody(arena, world);
        final vehicle = _vehicle(arena, body);
        for (var i = 0; i < 60; i++) {
          jj_world_step(world, _dt, 1);
        }
        final start = _place(arena, world, body);
        final wheels = arena<JJ_WheelState>(4);
        for (var i = 0; i < 150; i++) {
          jj_vehicle_set_input(vehicle, 0.7, 1, 0, 0);
          jj_world_step(world, _dt, 1);
        }
        jj_vehicle_state(vehicle, nullptr, wheels, 4);
        expect(wheels[0].steerAngle, isNot(0));
        expect(wheels[2].steerAngle, 0, reason: 'rear wheels do not steer');
        final now = _place(arena, world, body);
        expect(now[0], lessThan(start[0] - 1), reason: 'its right is -X');
      });
    });

    // A bar only moves load from one wheel to the other. One that pushed as
    // hard as the lean asks lifted the whole vehicle: it hopped off its
    // wheels at a kerb, or with no kerb at all, and rolled over.
    for (final (stiffness, kerb) in [
      (3000.0, true),
      (12000.0, true),
      (28000.0, true),
      (60000.0, false),
    ]) {
      test('a bar of ${stiffness.round()} keeps it on its wheels '
          '${kerb ? 'over a kerb' : 'in a bend on flat ground'}', () {
        using((arena) {
          final world = _world(arena);
          _ground(arena, world);
          if (kerb) {
            // 10 cm high, under the left wheels only, 4 m long.
            final shape = _boxShape(arena, 2);
            _body(
              arena,
              world,
              shape,
              x: 2.5,
              y: 1.9,
              z: -12,
              motion: JJ_MOTION_STATIC,
            );
            jj_shape_release(shape.cast());
          }
          final body = _carBody(arena, world);
          final vehicle = _vehicle(arena, body, comY: 0.4, antiRoll: stiffness);
          final state = arena<JJ_VehicleState>();
          var lean = 0.0, off = 0;
          for (var i = 0; i < 60 * 14; i++) {
            jj_vehicle_state(vehicle, state, nullptr, 0);
            final slow = state.ref.forwardSpeed < (kerb ? 5 : 12);
            final steering = kerb || i < 240 ? 0.0 : 0.3;
            jj_vehicle_set_input(vehicle, slow ? 0.5 : 0, steering, 0, 0);
            jj_world_step(world, _dt, 1);
            if (i < 90) continue;
            if (state.ref.wheelsOnGround == 0) off++;
            // How far its up (-Y) is from the world's.
            final at = _place(arena, world, body);
            final up = 1 - 2 * (at[3] * at[3] + at[5] * at[5]);
            lean = math.max(lean, math.acos(up.clamp(-1.0, 1.0)));
          }
          expect(_place(arena, world, body)[2], lessThan(-15), reason: 'drove');
          expect(lean * 180 / math.pi, lessThan(8), reason: 'degrees');
          expect(off, 0, reason: 'steps with no wheel on the ground');
        });
      });
    }

    test('wheel transforms sit at the wheels, under the body', () {
      using((arena) {
        final world = _world(arena);
        _ground(arena, world);
        final body = _carBody(arena, world);
        final vehicle = _vehicle(arena, body);
        for (var i = 0; i < 90; i++) {
          jj_world_step(world, _dt, 1);
        }
        final out = arena<Float>(4 * JJ_WHEEL_TRANSFORM_FLOATS);
        expect(jj_vehicle_wheel_transforms(vehicle, out, 4), 4);
        final car = _place(arena, world, body);
        for (var i = 0; i < 4; i++) {
          final o = i * JJ_WHEEL_TRANSFORM_FLOATS;
          expect((out[o] - car[0]).abs(), closeTo(0.9, 0.05));
          // Resting on the ground: its centre a radius above it.
          expect(out[o + 1], closeTo(-0.35, 0.08));
          final q = [out[o + 3], out[o + 4], out[o + 5], out[o + 6]];
          final length = math.sqrt(q.fold(0.0, (a, b) => a + b * b));
          expect(length, closeTo(1, 1e-3));
        }
      });
    });

    test('a moved centre of mass goes back when the vehicle goes', () {
      using((arena) {
        final world = _world(arena);
        final body = _carBody(arena, world);
        final bodies = JPH_PhysicsSystem_GetBodyInterface(
          jj_world_joltc(world),
        );
        final id = body & 0xFFFFFFFF;
        final com = arena<JPH_RVec3>();
        final position = arena<JPH_RVec3>();
        double drop() {
          JPH_BodyInterface_GetCenterOfMassPosition(bodies, id, com);
          JPH_BodyInterface_GetPosition(bodies, id, position);
          return com.ref.y - position.ref.y;
        }

        expect(drop(), closeTo(0, 1e-4));
        final vehicle = _vehicle(arena, body, comY: 0.3);
        expect(drop(), closeTo(0.3, 1e-4), reason: 'lower: +Y is down');
        jj_vehicle_destroy(vehicle);
        expect(jj_vehicle_valid(vehicle), isFalse);
        expect(jj_body_valid(body), isTrue);
        expect(drop(), closeTo(0, 1e-4));
        expect(jj_world_vehicle_count(world), 0);
      });
    });

    test('it goes with its body and its world; one per dynamic body', () {
      using((arena) {
        final world = _world(arena);
        final body = _carBody(arena, world);
        final vehicle = _vehicle(arena, body);
        expect(_vehicle(arena, body), 0, reason: 'a vehicle already');
        expect(jj_body_valid(vehicle), isFalse);
        expect(jj_joint_valid(vehicle), isFalse);
        expect(jj_ragdoll_valid(vehicle), isFalse);
        expect(jj_vehicle_valid(body), isFalse);
        jj_body_destroy(body);
        expect(jj_vehicle_valid(vehicle), isFalse);
        expect(jj_world_vehicle_count(world), 0);
        jj_vehicle_set_input(vehicle, 1, 0, 0, 0);
        jj_vehicle_destroy(vehicle);
        jj_world_step(world, _dt, 1);

        final still = _carBody(arena, world, motion: JJ_MOTION_KINEMATIC);
        expect(_vehicle(arena, still), 0, reason: 'not dynamic');

        final again = _vehicle(arena, _carBody(arena, world));
        jj_world_step(world, _dt, 1);
        jj_world_destroy(world);
        expect(jj_vehicle_valid(again), isFalse);
        expect(jj_vehicle_wheel_count(again), 0);
        jj_vehicle_destroy(again);
        expect(jj_live_worlds(), 0);
      });
    });

    test('a wheel brushing a wall does not climb it', () {
      using((arena) {
        final world = _world(arena);
        _ground(arena, world);
        // A wall 1.6 m high across the way, 25 m ahead (-Z).
        final half = arena<JPH_Vec3>();
        half.ref
          ..x = 10
          ..y = 0.8
          ..z = 0.4;
        final settings = JPH_BoxShapeSettings_Create(half, 0.05);
        final shape = JPH_BoxShapeSettings_CreateShape(
          settings,
        ).cast<JPH_Shape>();
        JPH_ShapeSettings_Destroy(settings.cast());
        final s = arena<JJ_BodySettings>();
        s.ref
          ..position[1] = -0.8
          ..position[2] = -25
          ..rotation[3] = 1
          ..motionType = JJ_MOTION_STATIC
          ..friction = 0.3;
        jj_body_create(world, shape, s);
        jj_shape_release(shape.cast());
        final body = _carBody(arena, world);
        final vehicle = _vehicle(arena, body, comY: 0.2);
        var highest = 0.0;
        for (var i = 0; i < 300; i++) {
          jj_vehicle_set_input(vehicle, 1, 0, 0, 0);
          jj_world_step(world, _dt, 1);
          highest = math.min(highest, _place(arena, world, body)[1]);
        }
        final now = _place(arena, world, body);
        expect(now[2], greaterThan(-25), reason: 'stopped by the wall');
        expect(highest, greaterThan(-1.6), reason: 'never lifted onto it');
      });
    });

    test('a reset stops the engine and the wheels', () {
      using((arena) {
        final world = _world(arena);
        _ground(arena, world);
        final body = _carBody(arena, world);
        final vehicle = _vehicle(arena, body);
        for (var i = 0; i < 120; i++) {
          jj_vehicle_set_input(vehicle, 1, 0, 0, 0);
          jj_world_step(world, _dt, 1);
        }
        jj_vehicle_reset(vehicle);
        final state = arena<JJ_VehicleState>();
        final wheels = arena<JJ_WheelState>(4);
        jj_vehicle_state(vehicle, state, wheels, 4);
        expect(state.ref.rpm, closeTo(1000, 1));
        for (var i = 0; i < 4; i++) {
          expect(wheels[i].angularVelocity, 0);
        }
      });
    });
  });
}
