## Unreleased

### Fixed

* An anti-roll bar moves load from one wheel to the other and no more than the lighter one carries. It pushed as hard as the lean asked, which lifted the vehicle: at a 10 cm kerb a truck with a bar of 12000 hopped off its wheels and rolled over, and with 28000 a bus did on flat ground. Bends are as they were; kerbs tip a vehicle less, at any stiffness.
* `JJ_VehicleSettings.antiRollStiffness` says what it is: not N/m but a speed, the same for any weight.

## 0.5.0

Jolt in the browser.

### Added

* The web runs Jolt, in JavaScript and WebAssembly builds: the package carries it as a WebAssembly file (`lib/assets/just_jolt.wasm`, 1.5 MB, 406 KB gzipped), with every function the native library has but three (`JPH_Shape_CastRay2`, `JPH_Shape_CollidePoint2`, `JPH_Shape_Draw`). One thread, and WebAssembly SIMD, which every current browser has. Until now `Jolt.start` said there that Jolt cannot run. Verified in Chrome on Windows.
* `Jolt.load({read, workerThreads})`: loads the library where it has to be loaded, which is the web, then starts it. On native platforms it is `Jolt.start`. A Flutter web app has the file among its assets.
* `package:just_jolt/memory.dart`: `dart:ffi`'s and `package:ffi`'s pointers, structs, `calloc` and arenas on native platforms, and classes of the same names on the web, so one source uses the bindings everywhere. Also `handleTag`, `handleId`, `newHandles` and `firstHandles`, which know how many bits a handle has, and `FloatBuffer` and `HandleBuffer` for batched reads.
* `tool/generate_web.dart` and `tool/build_web.dart` write the web's bindings and build its library, with Emscripten, for those who change the C layer. Apps need neither.

### Changed

* `package:just_jolt/ffi.dart` compiles for the web.
* On the web `Jolt.start` answers that Jolt is not loaded until `Jolt.load` has finished.

## 0.4.0

### Added

* Wheeled vehicles, Jolt's own (`VehicleConstraint` with a `WheeledVehicleController`): `jj_vehicle_create(body, settings)` makes a dynamic body a vehicle from a `JJ_VehicleSettings` — its up and forward, up to 8 wheels in left-right pairs (`JJ_VehicleWheel`: attachment point, suspension lengths, preload, spring frequency and damping, radius, width, steering, driven or not, brake and hand-brake torque, longitudinal and lateral grip scaling Jolt's tyre curves, inertia, damping), an engine (torque, idle and redline, inertia), a gearbox that shifts by itself (up to 8 forward ratios, reverse, shift points, switch time, clutch), differentials (one for each pair with a driven wheel; ratio, limited slip), anti-roll bars, a pitch/roll limit, and a centre-of-mass offset that lowers the body's centre of mass while it is a vehicle, its mass kept. The wheels are spheres cast on the body's own layer; sensors are passed over, and only ground within `maxSlopeAngle` (55° by default) of the world's up counts, so a wheel brushing a wall never climbs it. A vehicle's body is never ground, its own or another's: a wheel that met another car took its side or roof for road, climbed it, and lifted its own car onto two wheels.
* `jj_vehicle_set_input` (forward, steering, brake, hand brake; wakes the body), `jj_vehicle_state` (`JJ_VehicleState`: forward speed, rpm, gear, clutch, wheels on the ground, awake; `JJ_WheelState` per wheel: contact, ground body, point and normal, suspension length, spin, roll angle, steering, longitudinal and lateral slip), `jj_vehicle_wheel_transforms` (where to draw each wheel), `jj_vehicle_reset`, `jj_vehicle_destroy` (the body's own centre of mass back), `jj_vehicle_valid`, `jj_vehicle_body`, `jj_vehicle_wheel_count` and `jj_world_vehicle_count`.
* A vehicle goes with its body (`jj_body_destroy`) and its world, in any order; a body is a vehicle once.

### Changed

* Object handles carry a 3-bit kind (vehicles are the fifth) and a 13-bit world generation, down from 14. Handles stay opaque: compare a body's upper 32 bits with `jj_world_handle_tag`, as before.

## 0.3.0

### Added

* Ragdolls, Jolt's own (`Ragdoll`): `jj_ragdoll_create(world, parts, count, settings)` makes one from `JJ_RagdollPart`s — each a body with a shape, a place, a mass, and a swing-twist joint to the part it hangs from (pivot, twist and plane axes, two cone half-angles, a twist range, friction) — and `JJ_RagdollSettings` (layer, friction, restitution, damping, gravity, motion quality, user data). A part does not collide with its parent, nor with parts it overlaps as made; each ragdoll has a collision group of its own.
* `jj_ragdoll_destroy`, `jj_ragdoll_valid`, `jj_ragdoll_part_count`, `jj_ragdoll_body` (each part's body handle), `jj_ragdoll_set_pose` (every part at once, with velocities or at rest), `jj_ragdoll_read_pose`, `jj_ragdoll_drive` (velocities that reach a pose in a step), `jj_ragdoll_add_impulse` and `jj_world_ragdoll_count`. A ragdoll goes with its world, in any order; `jj_body_destroy` leaves a ragdoll's parts alone.

## 0.2.0

### Added

* `jj_world_set_collision_grid(world, collides)`: a world's 16 × 16 layer grid can change after it is made. The pair table and the broad phase's table are rebuilt from the new grid, characters take their layer's new row, and every body that can move is woken, so pairs at rest are judged by the new grid in the next step. A grid equal to the current one does nothing.

## 0.1.0

* Jolt Physics v5.6.0 for Dart. `Jolt` (in `package:just_jolt/just_jolt.dart`, safe on the web) starts Jolt's job system once and says whether the library is in the build; `package:just_jolt/ffi.dart` adds the bindings.
* Compiled only when the app asks: `hooks: user_defines: just_jolt: build: true` in its pubspec. An app that has just_jolt through another package builds and ships nothing.
* Jolt Physics v5.6.0 and joltc (`886e088`) compiled from source by a two-stage build hook (unity files, one shared defines map, no CMake). Windows x64 and Android arm64-v8a / x86_64; a dev flavour (`dev: true`) adds Jolt's debug renderer and asserts.
* `jj_*` C layer: worlds with layers from a 16 × 16 grid on Jolt's table filters, a per-world temporary allocator and one job system for the process; buffered contact/sensor/activation events; batch reads of the moving bodies; raycasts, shape casts and overlaps; `CharacterVirtual` characters; fixed, point, hinge, slider, distance and six-DOF joints; int64 handles with a world registry and validity guards; teardown in any order and `jj_destroy_all` for hot restart.
* `JJ_WorldSettings.restitutionCombine`: Jolt's own rule (the bouncier, the default), min, max or average. No axis convention: a character's up of zero means Jolt's +Y.
* Windows: every thread that runs Jolt commits its stack once, so Dart's sampling profiler (debug and profile builds), which follows RBP through MSVC code that keeps no frame pointers, never reads uncommitted stack and crashes the process.
* Static compound shapes: the bindings include `JPH_StaticCompoundShape*` and `JPH_CompoundShapeSettings_AddShape2`.
* Web, compiled to JavaScript or to WebAssembly: `package:just_jolt/just_jolt.dart` compiles, and `Jolt.start` says Jolt cannot run.
* On Windows, a build whose paths would pass the 259 characters MSVC and Dart's directory listing can open stops with a message that names the path, rather than a "cannot open" error for a file that is there.
* An example, `example/example.dart`: a ball dropped on a floor.
* `jj.h` documents every function and struct field, and the generated bindings carry the comments.
* `LICENSE` carries the Jolt and joltc MIT texts beside ours, in the form Flutter's licence page reads.
* Bindings generated by ffigen (`ffi-native`, asset `package:just_jolt/just_jolt`) for the `jj_*` layer and joltc's shapes and body interface.
