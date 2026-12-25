/// just_jolt's low-level API, the same on every platform:
///
/// - [Jolt], to start Jolt before anything else (on the web, to load it:
///   `Jolt.load`);
/// - the generated bindings: just_jolt's C helpers (`jj_*`, see
///   `src/jj/jj.h`) and the part of joltc that Dart uses directly (shapes
///   and the body interface, `JPH_*`).
///
/// They speak in pointers and structs: `dart:ffi`'s on native platforms,
/// classes of the same names on the web. `package:just_jolt/memory.dart` has
/// whichever it is, so code that imports it instead of `dart:ffi` compiles
/// everywhere.
library;

export 'src/jolt_loader.dart'
    if (dart.library.js_interop) 'src/web/jolt_loader.dart';
export 'src/native/bindings.g.dart'
    if (dart.library.js_interop) 'src/web/ffi.dart';
