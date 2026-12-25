/// The WebAssembly library: loading it, what it imports, and its memory.
library;

import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

@JS('WebAssembly.validate')
external bool _validate(JSUint8Array bytes);

@JS('WebAssembly.instantiate')
external JSPromise<_Instantiated> _instantiate(
  JSUint8Array bytes,
  _Imports imports,
);

@JS('performance.now')
external double _now();

extension type _Instantiated._(JSObject _) implements JSObject {
  external _Instance get instance;
}

extension type _Instance._(JSObject _) implements JSObject {
  external JSObject get exports;
}

extension type _Exports(JSObject _) implements JSObject {
  external _Memory get memory;
  @JS('_initialize')
  external void initialize();
  external int calloc(int count, int size);
  external void free(int address);
}

extension type _Memory._(JSObject _) implements JSObject {
  external JSArrayBuffer get buffer;
}

extension type _Imports._(JSObject _) implements JSObject {
  // ignore: non_constant_identifier_names
  external factory _Imports({_Env env, _Wasi wasi_snapshot_preview1});
}

extension type _Env._(JSObject _) implements JSObject {
  // ignore: non_constant_identifier_names
  external factory _Env({JSFunction emscripten_notify_memory_growth});
}

extension type _Wasi._(JSObject _) implements JSObject {
  // ignore: non_constant_identifier_names
  external factory _Wasi({JSFunction clock_time_get, JSFunction fd_write});
}

/// The smallest module with a SIMD instruction in it.
final Uint8List _simd = Uint8List.fromList(const [
  0, 97, 115, 109, 1, 0, 0, 0, 1, 5, 1, 96, 0, 1, 123, 3, //
  2, 1, 0, 10, 10, 1, 8, 0, 65, 0, 253, 15, 253, 98, 11,
]);

/// Why this browser cannot run the library; null when it can.
final String? browserReason = () {
  if (!globalContext.has('WebAssembly')) {
    return 'Jolt needs WebAssembly, which this browser does not have.';
  }
  if (!_validate(_simd.toJS)) {
    return 'Jolt needs WebAssembly SIMD, which this browser does not have.';
  }
  return null;
}();

_Exports? _exports;

/// The library's exports; throws before it is loaded.
JSObject get joltExports =>
    _exports ?? (throw StateError('Jolt is not loaded: await Jolt.load().'));

/// Compiles and starts the library in [bytes].
Future<void> loadLibrary(Uint8List bytes) async {
  final loaded = await _instantiate(
    bytes.toJS,
    _Imports(
      env: _Env(emscripten_notify_memory_growth: _grown.toJS),
      wasi_snapshot_preview1: _Wasi(
        clock_time_get: _clock.toJS,
        fd_write: _write.toJS,
      ),
    ),
  ).toDart;
  final exports = _Exports(loaded.instance.exports);
  _exports = exports;
  _grown(0);
  exports.initialize();
}

// ---- What it imports --------------------------------------------------------

/// The time in nanoseconds, into the 64-bit integer at [out].
int _clock(int id, JSAny? precision, int out) {
  final time = (_now() * 1e6).floorToDouble();
  final high = (time / 4294967296).floorToDouble();
  joltUints[out >> 2] = (time - high * 4294967296).toInt();
  joltUints[(out >> 2) + 1] = high.toInt();
  return 0;
}

/// What Jolt writes to its output, into Dart's: [count] pieces, each an
/// address and a length at [pieces].
int _write(int file, int pieces, int count, int written) {
  final bytes = BytesBuilder();
  for (var i = 0; i < count; i++) {
    final from = joltUints[(pieces >> 2) + 2 * i];
    final length = joltUints[(pieces >> 2) + 2 * i + 1];
    bytes.add(Uint8List.sublistView(joltBytes, from, from + length));
  }
  joltUints[written >> 2] = bytes.length;
  final text = utf8.decode(bytes.takeBytes(), allowMalformed: true).trimRight();
  // ignore: avoid_print
  if (text.isNotEmpty) print(text);
  return 0;
}

/// Its memory is somewhere else now.
void _grown(int memory) {
  final buffer = _exports!.memory.buffer;
  joltFloats = JSFloat32Array(buffer).toDart;
  joltInts = JSInt32Array(buffer).toDart;
  joltUints = JSUint32Array(buffer).toDart;
  joltBytes = JSUint8Array(buffer).toDart;
}

// ---- Its memory -------------------------------------------------------------

/// The library's memory as floats. Replaced when the memory grows: read
/// this each time.
Float32List joltFloats = Float32List(0);

/// The library's memory as 32-bit integers, as [joltFloats].
Int32List joltInts = Int32List(0);

/// The library's memory as unsigned 32-bit integers, as [joltFloats].
Uint32List joltUints = Uint32List(0);

/// The library's memory as bytes, as [joltFloats].
Uint8List joltBytes = Uint8List(0);

/// The library's `calloc`; 0 when there is no memory left.
int joltCalloc(int count, int size) =>
    _Exports(joltExports).calloc(count, size);

/// The library's `free`.
void joltFree(int address) => _Exports(joltExports).free(address);

const int _two32 = 4294967296;

/// The float at [address].
double loadFloat(int address) => joltFloats[address >> 2];

/// Writes the float at [address].
void storeFloat(int address, double value) => joltFloats[address >> 2] = value;

/// The 32-bit integer at [address].
int loadInt32(int address) => joltInts[address >> 2];

/// Writes the 32-bit integer at [address].
void storeInt32(int address, int value) => joltInts[address >> 2] = value;

/// The unsigned 32-bit integer at [address].
int loadUint32(int address) => joltUints[address >> 2];

/// Writes the unsigned 32-bit integer at [address].
void storeUint32(int address, int value) => joltUints[address >> 2] = value;

/// The bool at [address].
bool loadBool(int address) => joltBytes[address] != 0;

/// Writes the bool at [address].
void storeBool(int address, bool value) => joltBytes[address] = value ? 1 : 0;

/// The 64-bit integer at [address], from its two halves: compiled to
/// JavaScript, Dart has no `Int64List`.
int loadInt64(int address) =>
    joltUints[address >> 2] + joltInts[(address >> 2) + 1] * _two32;

/// Writes the 64-bit integer at [address].
void storeInt64(int address, int value) {
  final low = value & 0xFFFFFFFF;
  joltUints[address >> 2] = low;
  joltInts[(address >> 2) + 1] = (value - low) ~/ _two32;
}

// ---- Stand-ins for functions' addresses ---------------------------------------

/// What `addresses.jj_shape_release` stands for: no address is below 0.
const int shapeReleaseCallback = -1;

/// What `addresses.jj_world_finalize` stands for.
const int worldFinalizeCallback = -2;

/// What `calloc.nativeFree` stands for.
const int freeCallback = -3;
