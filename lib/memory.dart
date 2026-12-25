/// The memory just_jolt's functions read and write, the same on every
/// platform: `dart:ffi`'s pointers, structs and arrays (and `package:ffi`'s
/// `calloc` and arenas) over native memory, and on the web classes of the
/// same names over the WebAssembly library's memory.
///
/// Import this in place of `dart:ffi` and `package:ffi`, and code using
/// `package:just_jolt/ffi.dart` compiles everywhere. What differs is how
/// long a view lasts: on the web the library's memory moves when it grows,
/// so a typed list over it ([FloatPointer.asTypedList]) is for use at once.
/// [FloatBuffer] and [HandleBuffer] are memory whose contents Dart keeps.
///
/// A handle is an `int` of 64 bits on native platforms and 53 on the web:
/// take it apart with [handleTag] and [handleId], and list handles with
/// [newHandles] (JavaScript has no `Int64List`).
library;

export 'src/native/memory.dart'
    if (dart.library.js_interop) 'src/web/memory.dart';
