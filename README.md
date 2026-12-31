# Just Jolt

[Jolt Physics](https://github.com/jrouwe/JoltPhysics) v5.6.0 for Dart. Jolt is reached through the [joltc](https://github.com/amerkoleci/joltc) C API and a small C layer of our own (`src/jj/`) that gives Dart what joltc cannot: batched reads, events buffered off Jolt's worker threads, queries into caller buffers, characters, joints, ragdolls and wheeled vehicles. On native platforms everything is compiled from source by the package's build hook; for browsers the package carries Jolt as WebAssembly. Plain Dart: it works in Flutter apps and Dart programs alike, and depends on no engine.

```yaml
# The app's pubspec.yaml
dependencies:
  just_jolt: ^0.5.0

hooks:
  user_defines:
    just_jolt:
      build: true # native platforms: without this nothing is compiled or shipped
```

```dart
import 'package:just_jolt/ffi.dart';
import 'package:just_jolt/memory.dart';

Future<void> main() async {
  // Loads the library on the web; the same as Jolt.start() elsewhere.
  final reason = await Jolt.load();
  if (reason != null) throw UnsupportedError(reason);
  using((Arena arena) {
    final settings = arena<JJ_WorldSettings>();
    settings.ref.gravity[1] = -9.81;
    for (var i = 0; i < JJ_LAYER_COUNT; i++) {
      settings.ref.collides[i] = 0xFFFF;
    }
    final world = jj_world_create(settings);
    // … jj_body_create, jj_world_step, jj_get_active_transforms …
    jj_world_destroy(world);
  });
}
```

- `package:just_jolt/just_jolt.dart` — `Jolt`: whether the library is in this build, its version, and its one job system.
- `package:just_jolt/ffi.dart` — `Jolt` and the generated bindings (`jj_*` and joltc's `JPH_*` functions for shapes and the body interface).
- `package:just_jolt/memory.dart` — the pointers, structs and arenas those take: `dart:ffi`'s and `package:ffi`'s on native platforms, classes of the same names on the web. Import it in place of the two and your code compiles for both.

The whole program, a ball dropped on a floor, is in [`example/example.dart`](example/example.dart). For a game engine's 3D physics on top of it, see just_physics_engine's `JoltPhysicsEngine`.

## Why the build switch

Only the app's own pubspec can turn a hook's user-defines on, so an app that gets just_jolt through another package (a 2-D game on a physics engine that can also do 3-D) builds nothing: no compile time, no 1.5–2.7 MB library, no licences to ship. `Jolt.start` says what to add when the library is missing. The switch is for native platforms: the web compiles nothing.

## Platforms

| Platform | Status |
|---|---|
| Windows x64 | Built and tested here (MSVC). |
| Android arm64-v8a, x86_64 | Built by the hook (NDK r26 or newer); checked on a device by hand. 16 KB page-aligned, with the C++ runtime linked in (no `libc++_shared.so` to ship). 32-bit ABIs build nothing, and `Jolt.start` says so. |
| Linux, macOS, iOS | Should build (clang); untested. |
| Web (JavaScript and WebAssembly) | Tested in Chrome on Windows; Firefox, Safari and phones are untested. Needs WebAssembly SIMD, which every current browser has; `Jolt.start` says so where it is missing. See below. |

On Windows, MSVC and Dart's directory listing cannot open a path longer than 259 characters. The hook builds in the app's `.dart_tool` folder, so keep the app's folder path under about 175 characters; a build that would pass the limit stops and names the path.

## The web

`lib/assets/just_jolt.wasm` is Jolt and our C layer as WebAssembly: 1.5 MB, 406 KB as gzip sends it. A web app downloads it when it calls `Jolt.load()`, and only then, so a game without 3D never fetches it (a Flutter web build still copies the file into its assets).

- **Load before use.** Fetching is asynchronous, so call `await Jolt.load()` first; `Jolt.start()` before that answers that Jolt is not loaded yet. It is null when Jolt is ready, else the reason, as `Jolt.start` is.
- **Where the file comes from.** `Jolt.load()` fetches `packages/just_jolt/assets/just_jolt.wasm` next to the page, where Dart's own web tools serve it. In a Flutter app the file is an asset (this package's pubspec lists it, for the web only): pass `Jolt.load(read: …)` a function that reads it from the asset bundle, as just_physics_engine does for you.
- **One thread.** `workerThreads` has no effect, and a step runs on the page's own thread. 500 boxes of which about 120 are moving take 0.2 ms a step in Chrome, against 0.09 ms on Windows natively (one laptop).
- **Handles have 53 bits**, not 64, so that JavaScript's numbers hold them. Take them apart with `handleTag` and `handleId`, and keep lists of them in what `newHandles` gives, and one source serves both.
- **Views are short-lived.** The library's memory moves when it grows: use a typed list over it at once, or keep the contents in a `FloatBuffer` or `HandleBuffer`.
- **Left out:** `JPH_Shape_CastRay2` and `JPH_Shape_CollidePoint2`, which call back into Dart, `JPH_Shape_Draw`, and the dev flavour (`jj_debug_lines` gives nothing).

## How it builds

This is the native build; [CONTRIBUTING.md](https://github.com/just-unknown-dev/just-jolt/blob/main/CONTRIBUTING.md) has the web's, which only this package's developers run.

There is no CMake step. `hook/build.dart` compiles everything when an app builds with `build: true`:

1. **`jolt_core`** (static, never bundled): Jolt's 130 unconditional sources, grouped into 6 unity files generated in the build directory from the source list in `src/jolt/Jolt/Jolt.cmake` (`unityFiles` in `hook/build.dart`). Optional parts (ObjectStream, GPU compute backends, shader wrappers) are left out.
2. **`just_jolt`** (the bundled library, asset id `package:just_jolt/just_jolt`): `src/jj/jj_capi.cpp`, which compiles joltc and our `jj_*` layer in one translation unit.

Both stages use the same `JPH_*` defines; Jolt checks them when it initialises and aborts on a mismatch.

| | |
|---|---|
| Defines | `JPH_OBJECT_LAYER_BITS=32`; on x64 `JPH_USE_SSE4_1`, `JPH_USE_SSE4_2` (no AVX); stage 2 `JPH_SHARED_LIBRARY_BUILD` |
| MSVC | `/GR- /fp:fast /bigobj /Zc:inline` |
| clang | `-fno-rtti -fno-exceptions -fvisibility=hidden -pthread`; x64 adds `-msse4.2 -mpopcnt` |
| Android / Linux | link `libm`; Android links `c++_static` |

The first Windows build takes about 40 s and makes a 1.5 MB DLL; the Android library is about 2.7 MB per ABI.

### Dev flavour

Jolt's debug renderer (`jj_debug_lines`) and its asserts (printed on stderr, never a breakpoint) are compiled in when the app asks:

```yaml
hooks:
  user_defines:
    just_jolt:
      build: true
      dev: true
```

## Our C layer (`src/jj/jj.h`)

joltc covers most of Jolt; the layer adds what joltc lacks or what cannot cross into Dart:

- **Worlds** whose collision layers come from a 16 × 16 grid, through Jolt's table filters, with broad-phase layers for static, moving, sensor and character bodies; `jj_world_set_collision_grid` changes the grid of a live world. Each world owns its temporary allocator; one job system serves the whole process. A world picks how contacts mix restitution (`restitutionCombine`: Jolt's rule, min, max or average).
- **Events.** Jolt calls its listeners on worker threads in the middle of a step, so they cannot call into Dart. Contact begin/stay/end, sensor begin/end and body sleep/wake are buffered natively and drained after the step. A body falling asleep keeps its contacts (Jolt drops and refinds them; the layer hides that).
- **Batch reads**: the moving bodies' poses and velocities in one call, and those that fell asleep since the last read.
- **Queries** into caller-owned buffers: raycast, shape cast, overlap; closest or all hits; a layer mask and one ignored body.
- **Characters** (`CharacterVirtual`): `jj_character_step` sets the velocity and runs `ExtendedUpdate` — walking stairs, sticking to the floor — and returns the ground state, normal and velocity. With an inner body, sensors detect the character and rays hit it.
- **Joints**: fixed, point, hinge, slider, distance and six-DOF, with limits and motors. A hinge's angle and a slider's position are body A's, measured from body B.
- **Teardown in any order.** Handles are int64s packing a world slot and generation with a `BodyID` or an index and sequence, checked on every call: a handle from a destroyed world never reaches a new one. Destroying a body destroys its joints. `jj_destroy_all` frees everything on a hot restart.

No axis convention is assumed: a world takes its gravity and a character its up (zero means Jolt's +Y).

## Updating Jolt or joltc

1. Replace `src/jolt/Jolt/` (only that folder, plus `src/jolt/LICENSE`) and the three files in `src/joltc/`.
2. `dart run ffigen --config ffigen.yaml` regenerates `lib/src/native/bindings.g.dart`, and `dart tool/generate_web.dart` the web's side of it.
3. `dart tool/build_web.dart <emscripten>` builds the web's library again (see CONTRIBUTING.md).
4. Run the tests (`dart test`). The hook regenerates the unity files from the new `Jolt.cmake`; a source that clashes inside a unity file goes in `isolatedSources` in `hook/build.dart`.

## Licences

just_jolt's own code is under the BSD 3-Clause licence. It builds and bundles **Jolt Physics** v5.6.0 (© 2021 Jorrit Rouwe, MIT) and **joltc** (commit `886e088`, © Amer Koleci and Contributors, MIT). The web's library also holds parts of the **Emscripten** runtime and the **musl** C library (both MIT), and of LLVM's C++ library. The texts are in `LICENSE`, in the form Flutter reads, so a Flutter app's licence page lists them without any code.
