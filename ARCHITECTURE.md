# just_jolt architecture

```
lib/just_jolt.dart        Jolt (conditional: native or web)
lib/ffi.dart              Jolt and the bindings (conditional)
lib/memory.dart           pointers, structs, arenas, handles (conditional)
lib/src/jolt_loader.dart  Jolt, native: jj_init once, availability, hot-restart clean-up
lib/src/native/           bindings.g.dart: ffigen (ffi-native), jj_* + joltc shapes/body
                          interface; memory.dart: dart:ffi and package:ffi, re-exported
lib/src/web/              jolt_loader.dart: Jolt; library.dart: the WebAssembly instance;
                          memory.dart: dart:ffi's names over its memory; bindings.g.dart
lib/assets/just_jolt.wasm the web's library, built by tool/build_web.dart
hook/build.dart           two-stage native build, only with `build: true`
tool/generate_web.dart    writes the web's side from the native bindings
src/jj/jj.h, jj_capi.cpp  our C layer (one TU with joltc.cpp)
src/web/                  generated: the web's C entry points and its export list
src/jolt/Jolt, src/joltc  vendored Jolt v5.6.0 and joltc 886e088
```

just_jolt is plain Dart and depends on no other just_* package: it makes Jolt usable from Dart and knows nothing of any engine. just_physics_engine's `JoltPhysicsEngine` is one user.

## Native build

Nothing is built unless the app's own pubspec sets `hooks: user_defines: just_jolt: build: true` (only the root package's user-defines reach a hook). An app that has just_jolt only through another package — a 2-D game on a physics engine that can also do 3-D — neither compiles nor ships Jolt, and `Jolt.start` says what to add.

Stage 1 makes the static `jolt_core` from 6 generated unity files; stage 2 makes the bundled `just_jolt` library from `jj_capi.cpp`, which `#include`s `joltc.cpp` and `joltc_assert.cpp` so our layer can use Jolt's C++ API and joltc's internals (its `JPH_PhysicsSystem` wrapper) directly. Both stages get one defines map; `JPH_SHARED_LIBRARY_BUILD` (stage 2) exports joltc's `JPH_*` functions along with our `jj_*` ones. On Android only arm64-v8a and x86_64 build: finalizer tokens carry 64-bit handles in a pointer.

## The web

Browsers have no `dart:ffi`, so the web has its own way to the same C functions:

- **The library.** `tool/build_web.dart` compiles the same C++ as the hook (the unity files, `jj_capi.cpp`) with Emscripten into one WebAssembly file without any JavaScript of its own, on one thread, with Jolt's SSE code turned into WebAssembly SIMD. It ships in `lib/assets`, since an app's developer can't be asked to have Emscripten. It imports three functions (memory growth, a clock, writing to the console), which `lib/src/web/library.dart` gives it.
- **The bindings.** `tool/generate_web.dart` reads `lib/src/native/bindings.g.dart` and writes a Dart function for every C function and a class for every struct, with the same names and types, over the library's memory. The offsets it uses are the C compiler's: `src/web/jj_web.g.cpp` holds a `static_assert` for the size and for every field of every struct, so a layout that differs does not compile. `test/web_library_test.dart` fails when the bindings or the library are older than what they are made from.
- **Memory.** `lib/memory.dart` is `dart:ffi` and `package:ffi` on native platforms and classes of the same names on the web, so code over the bindings (just_physics_engine's `JoltWorld`) is one source. The memory can grow during any call that allocates, and every JavaScript view over it is dead from then on: `Pointer.asTypedList` makes a new view each time it finds the buffer changed, and `FloatBuffer` and `HandleBuffer` hold a Dart list to read into where the contents are kept.
- **Handles.** JavaScript's integers are exact to 53 bits, so under `__EMSCRIPTEN__` a world's generation has 21 bits, and the upper part of an object's handle 21: 10 of its world's generation, 3 of its kind, 8 of its slot. The native split is untouched. A handle comes back only after a slot's generation has gone round, which is 1,024 worlds made in the same slot. A 64-bit integer can't cross to JavaScript cheaply, so functions that take or return handles have a twin, `jjw_*`, that uses doubles.
- **Loading** is asynchronous there and nowhere else, which is why `Jolt.load` exists beside `Jolt.start`; native platforms have it too, and it is `start`.

## Who calls what

| From Dart | Through |
|---|---|
| Shapes (box … height field, offsets) | joltc `JPH_*ShapeSettings_*` / `JPH_RotatedTranslatedShape_Create` |
| Velocities, forces, impulses, friction, gravity factor, motion quality, teleports, kinematic moves, wake | joltc `JPH_BodyInterface_*` on the world's body interface (`jj_world_joltc`) |
| Worlds, bodies, layers, batch reads, events, queries, joints, ragdolls, vehicles, characters, debug lines | `jj_*` |

Calls through joltc's body interface take a raw `BodyID`. A caller should only make them for handles carrying the world's own tag (`jj_world_handle_tag`), and never move a static body kinematically (Jolt would dereference its missing motion properties). Jolt itself checks the `BodyID`'s sequence number, so a destroyed body's ID is passed over.

## Axes and material mixing

The layer assumes no axis convention: a world takes its gravity and a character its up (zero means Jolt's +Y). `JJ_WorldSettings.restitutionCombine` picks how a contact mixes its bodies' restitution — `JJ_COMBINE_DEFAULT` (Jolt's rule, the bouncier), `_MIN`, `_MAX` or `_AVERAGE`. Friction mixes by Jolt's rule, the geometric mean.

## Layers

Object layer = kind × 16 + layer, 64 in all; kinds are static, moving (dynamic and kinematic), sensor and character (a `CharacterVirtual`'s inner body), each its own broad-phase layer. Two object layers collide when the grid says their layers do (both rows) and their kinds may touch:

| | static | moving | sensor | character |
|---|---|---|---|---|
| static | – | ✓ | ✓ | – |
| moving | ✓ | ✓ | ✓ | ✓ |
| sensor | ✓ | ✓ | – | ✓ |
| character | – | ✓ | ✓ | – |

Built when the world is made into Jolt's `ObjectLayerPairFilterTable`, `BroadPhaseLayerInterfaceTable` and `ObjectVsBroadPhaseLayerFilterTable`. `jj_world_set_collision_grid` fills the pair table again and makes the object-vs-broad-phase table again in place (the physics system holds it by reference), gives each character its layer's new row, and wakes every body that can move, so pairs at rest are judged by the new grid in the next step. Queries filter by a layer mask and two flags (sensors, characters). A character's own sweeps see static and moving bodies on its grid row; character-versus-character collision (`CharacterVsCharacterCollisionSimple`) is limited to characters whose layers collide.

## Threads, locks and teardown

- One `JobSystemThreadPool` for the process, made by `jj_init` and never destroyed, so no step can outlive it. Each world has its own `TempAllocatorImplWithMallocFallback`.
- Every entry point takes one recursive lock: a `NativeFinalizer` may run on another thread, and a destroy must never overlap a step. Jolt's listeners run on worker threads during a step and only append to the world's event buffer under its own mutex; nothing calls Dart.
- A world is torn down listeners first, then characters (their inner bodies need the system), joints (they point at bodies), bodies, the system, and what it used.
- Handles: world = generation(32) | slot+1; object = generation(13) | type(3) | slot+1(16) | low(32), where low is the `BodyID` or, for a joint, ragdoll, vehicle or character, a 12-bit sequence and 20-bit index. Every function resolves and checks a handle before use; dead ones do nothing.
- `Jolt.start`, in a debug build, calls `jj_destroy_all` the first time an isolate starts Jolt: a hot restart drops the Dart objects but not the native worlds. Use Jolt from one isolate per process (`dart test` runs this package's files one at a time for that reason, `dart_test.yaml`).
- **Windows: the Dart profiler and the stack.** In debug and profile builds Dart's sampling profiler walks the isolate thread's native stack by following RBP, checking only that each frame pointer lies inside the thread's stack. MSVC's x64 code keeps no frame pointers, so while Jolt runs RBP can hold any value; if it points at stack that was never used (reserved, not yet committed), the profiler's read crashes the process — measured at about one `flutter test` run in 25, always the first steps of the first world, when Jolt first takes the stack deeper than anything before it. Every entry point that runs deep Jolt code therefore commits the calling thread's stack once (`commitStack`, all but the last 128 KB), so there is no uncommitted stack left to read. Linux, Android and Apple stacks are readable throughout and need nothing.

## Events

Contact begin/end are counted per body pair (a compound touches with many sub-shapes). Jolt drops a pair's contact when a body falls asleep and finds it again when it wakes; the layer keeps such a pair "dormant" with no end event, resumes it silently, and only reports an end if the bodies are awake for a step without touching, or one of them is destroyed. Stay events (one per pair per step) and activation events are opt-in per world.

## Characters

`jj_character_step` sets the velocity Dart computed and runs `CharacterVirtual::ExtendedUpdate` with the world's gravity, the step-down (stick to floor) and step-up (stairs) vectors. After each world step every character's ground velocity is refreshed, so the next velocity Dart computes already includes a moving platform's motion. The capsule is shifted along "up" so the character's position is its feet.

## Vehicles

`jj_vehicle_create` makes Jolt's `VehicleConstraint` with a `WheeledVehicleController` on a dynamic body, and registers it both as a constraint and as a step listener (Jolt moves the wheels in `OnStep`, before the solver). The settings struct is flat: wheels in left-right pairs, so a differential is made for each pair with a driven wheel (the engine's torque shared evenly) and an anti-roll bar for each pair; the gearbox always shifts by itself. Each wheel's tyre curves are Jolt's own, scaled by its grips. The wheels are spheres cast with `VehicleCollisionTesterCastSphere` on the body's own object layer, so they feel what the body would collide with (Jolt's tester passes sensors over), and only ground within `maxSlopeAngle` of the world's up counts: a wheel brushing a wall does not take its face for ground and climb it.

A moved centre of mass wraps the body's shape in an `OffsetCenterOfMassShape` while it is a vehicle, keeping its mass (`MotionProperties::ScaleToMass`); `jj_vehicle_destroy` puts the body's own shape back. A vehicle holds its `Body*`, so `jj_body_destroy` and a world's teardown remove the body's vehicle first, without restoring a shape the body is about to lose.

`jj_vehicle_wheel_transforms` asks Jolt for each wheel's world transform with the vehicle's own right (forward × up) and up as the wheel model's axes: a wheel cut from the vehicle's model, in the body's axes, lands on the wheel steered and rolled.

## Tests

`dart test` (the VM): `test/native_test.dart` (raw bindings: create/step/destroy, handle kinds, teardown in any order, 200 worlds, repeated hot restarts, ragdolls, vehicles), `test/loader_test.dart` (`Jolt`), `test/restitution_test.dart` (each combine rule on a bouncy ball and a dead floor), `test/build_switch_test.dart` (the hook builds nothing without `build: true`) and `test/web_library_test.dart` (the web's side is up to date). The first three run in a browser as well (`dart test -p chrome`, with or without `--compiler dart2wasm`), with `test/web_test.dart`: loading, and memory that moves. Bodies, events, queries, joints, ragdolls, vehicles and characters through a whole physics interface are tested where that interface lives, in just_physics_engine (`test/physics_3d/jolt_*_test.dart`).
