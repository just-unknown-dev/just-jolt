/// `dart:ffi`'s names, as far as just_jolt's bindings and their users need
/// them, over the WebAssembly library's memory (see
/// `package:just_jolt/memory.dart`).
library;

import 'dart:collection';
import 'dart:typed_data';

import 'bindings.g.dart' show jj_shape_release, jj_world_destroy, structSizes;
import 'library.dart';

// ---- Types ------------------------------------------------------------------

/// A type the library's memory holds.
abstract base class NativeType {
  /// Only a name: never made.
  const NativeType();
}

/// Nothing.
final class Void extends NativeType {
  const Void._();
}

/// A 32-bit float.
final class Float extends NativeType {
  const Float._();
}

/// An 8-bit integer from 0.
final class Uint8 extends NativeType {
  const Uint8._();
}

/// A 32-bit integer.
final class Int32 extends NativeType {
  const Int32._();
}

/// A 32-bit integer from 0.
final class Uint32 extends NativeType {
  const Uint32._();
}

/// A 64-bit integer, of which Dart sees 53 bits exactly.
final class Int64 extends NativeType {
  const Int64._();
}

/// A function of type [T].
final class NativeFunction<T extends Function> extends NativeType {
  const NativeFunction._();
}

/// A type only the library knows the inside of.
abstract base class Opaque extends NativeType {
  /// Only a name: never made.
  const Opaque();
}

/// A struct in the library's memory.
abstract base class Struct extends NativeType {
  /// The one at [address].
  const Struct(this.address);

  /// Where it starts.
  final int address;
}

/// An array inside a struct.
final class Array<T extends NativeType> extends NativeType {
  /// The one at [address].
  const Array.at(this.address);

  /// Where it starts.
  final int address;
}

/// How many bytes a [T] takes.
int sizeOf<T extends NativeType>() => switch (T) {
  const (Uint8) => 1,
  const (Float) || const (Int32) || const (Uint32) => 4,
  const (Int64) => 8,
  _ =>
    structSizes[T] ??
        (throw ArgumentError('just_jolt: $T has no size on the web')),
};

/// An address in the library's memory.
final class Pointer<T extends NativeType> extends NativeType {
  /// The one to [address].
  const Pointer.fromAddress(this.address);

  /// Bytes from the start of the memory; 0 is [nullptr].
  final int address;

  /// The same address, to a [U].
  Pointer<U> cast<U extends NativeType>() => Pointer.fromAddress(address);

  @override
  bool operator ==(Object other) =>
      other is Pointer && other.address == address;

  @override
  int get hashCode => address.hashCode;

  @override
  String toString() => 'Pointer<$T>: address=0x${address.toRadixString(16)}';
}

/// The pointer to nothing.
const Pointer<Never> nullptr = Pointer.fromAddress(0);

// ---- Reading and writing ----------------------------------------------------

/// Floats at a pointer.
extension FloatPointer on Pointer<Float> {
  /// The one here.
  double get value => joltFloats[address >> 2];

  /// Writes the one here.
  set value(double value) => joltFloats[address >> 2] = value;

  /// The one [index] after this.
  double operator [](int index) => joltFloats[(address >> 2) + index];

  /// Writes the one [index] after this.
  void operator []=(int index, double value) =>
      joltFloats[(address >> 2) + index] = value;

  /// The pointer [offset] floats on.
  Pointer<Float> operator +(int offset) =>
      Pointer.fromAddress(address + 4 * offset);

  /// [length] floats, for use at once: the view is of no use after the
  /// library's memory grew, which any call may make it do.
  Float32List asTypedList(int length) => Float32List.sublistView(
    joltFloats,
    address >> 2,
    (address >> 2) + length,
  );
}

/// Unsigned 32-bit integers at a pointer.
extension Uint32Pointer on Pointer<Uint32> {
  /// The one here.
  int get value => joltUints[address >> 2];

  /// Writes the one here.
  set value(int value) => joltUints[address >> 2] = value;

  /// The one [index] after this.
  int operator [](int index) => joltUints[(address >> 2) + index];

  /// Writes the one [index] after this.
  void operator []=(int index, int value) =>
      joltUints[(address >> 2) + index] = value;
}

/// 64-bit integers at a pointer.
extension Int64Pointer on Pointer<Int64> {
  /// The one here.
  int get value => loadInt64(address);

  /// Writes the one here.
  set value(int value) => storeInt64(address, value);

  /// The one [index] after this.
  int operator [](int index) => loadInt64(address + 8 * index);

  /// Writes the one [index] after this.
  void operator []=(int index, int value) =>
      storeInt64(address + 8 * index, value);
}

/// Bytes at a pointer.
extension Uint8Pointer on Pointer<Uint8> {
  /// The one here.
  int get value => joltBytes[address];

  /// Writes the one here.
  set value(int value) => joltBytes[address] = value;

  /// The one [index] after this.
  int operator [](int index) => joltBytes[address + index];

  /// Writes the one [index] after this.
  void operator []=(int index, int value) => joltBytes[address + index] = value;

  /// [length] bytes, for use at once, as [FloatPointer.asTypedList].
  Uint8List asTypedList(int length) =>
      Uint8List.sublistView(joltBytes, address, address + length);
}

/// An array of floats in a struct.
extension FloatArray on Array<Float> {
  /// The one at [index].
  double operator [](int index) => joltFloats[(address >> 2) + index];

  /// Writes the one at [index].
  void operator []=(int index, double value) =>
      joltFloats[(address >> 2) + index] = value;
}

/// An array of unsigned 32-bit integers in a struct.
extension Uint32Array on Array<Uint32> {
  /// The one at [index].
  int operator [](int index) => joltUints[(address >> 2) + index];

  /// Writes the one at [index].
  void operator []=(int index, int value) =>
      joltUints[(address >> 2) + index] = value;
}

// ---- Making and freeing -----------------------------------------------------

/// The library's `calloc` and `free`.
const calloc = Calloc._();

/// See [calloc].
final class Calloc {
  const Calloc._();

  /// Room for [count] [T]s, filled with zeros.
  Pointer<T> call<T extends NativeType>([int count = 1]) {
    final address = joltCalloc(count, sizeOf<T>());
    if (address == 0) {
      throw ArgumentError('just_jolt: no memory for $count of $T');
    }
    return Pointer.fromAddress(address);
  }

  /// Frees what [call] made.
  void free(Pointer<NativeType> pointer) => joltFree(pointer.address);

  /// [free], for a [NativeFinalizer].
  Pointer<NativeFunction<Void Function(Pointer<Void>)>> get nativeFree =>
      const Pointer.fromAddress(freeCallback);
}

/// Memory freed together.
final class Arena {
  final List<int> _made = [];

  /// Room for [count] [T]s, filled with zeros, until [releaseAll].
  Pointer<T> call<T extends NativeType>([int count = 1]) {
    final pointer = calloc<T>(count);
    _made.add(pointer.address);
    return pointer;
  }

  /// Frees it all.
  void releaseAll() {
    _made.forEach(joltFree);
    _made.clear();
  }
}

/// Runs [run] with an [Arena] that is freed after it.
R using<R>(R Function(Arena arena) run) {
  final arena = Arena();
  try {
    return run(arena);
  } finally {
    arena.releaseAll();
  }
}

/// What a [NativeFinalizer] can be attached to.
abstract interface class Finalizable {}

/// Does what the native function [callback] stands for does with [token].
void _run(int callback, int token) {
  switch (callback) {
    case shapeReleaseCallback:
      jj_shape_release(Pointer.fromAddress(token));
    case worldFinalizeCallback:
      jj_world_destroy(token);
    case freeCallback:
      joltFree(token);
    default:
      throw ArgumentError('just_jolt: no function at $callback');
  }
}

/// Calls one of the library's functions when an object is gone. (On the web
/// a Dart [Finalizer]: whenever the browser gets to it.)
final class NativeFinalizer {
  /// Calls [callback]: `calloc.nativeFree` or one of the bindings'
  /// `addresses`.
  NativeFinalizer(
    Pointer<NativeFunction<Void Function(Pointer<Void>)>> callback,
  ) : _finalizer = Finalizer((token) => _run(callback.address, token));

  final Finalizer<int> _finalizer;

  /// Calls the function with [token] when [value] is gone.
  void attach(
    Finalizable value,
    Pointer<Void> token, {
    Object? detach,
    int? externalSize,
  }) => _finalizer.attach(value, token.address, detach: detach);

  /// Forgets what was attached with [detach].
  void detach(Object detach) => _finalizer.detach(detach);
}

// ---- Handles and buffers ----------------------------------------------------

/// The upper part of [handle], which every body, joint and character handle
/// of a world shares (`jj_world_handle_tag`).
int handleTag(int handle) => handle ~/ 4294967296;

/// The lower 32 bits of [handle]: for a body, Jolt's own id.
int handleId(int handle) => handle & 0xFFFFFFFF;

/// A list for [length] handles, all 0.
List<int> newHandles(int length) => List.filled(length, 0);

/// The first [count] of [handles] (made by [newHandles]), without copying.
List<int> firstHandles(List<int> handles, int count) =>
    count == handles.length ? handles : _First(handles, count);

final class _First extends ListBase<int> {
  _First(this._list, this.length);

  final List<int> _list;

  @override
  final int length;

  @override
  set length(int value) => throw UnsupportedError('a view of a longer list');

  @override
  int operator [](int index) =>
      _list[RangeError.checkValidIndex(index, this, null, length)];

  @override
  void operator []=(int index, int value) =>
      _list[RangeError.checkValidIndex(index, this, null, length)] = value;
}

final Finalizer<int> _freed = Finalizer(joltFree);

/// Room for [length] floats that the library writes and Dart reads.
final class FloatBuffer {
  /// Room for [length] floats.
  FloatBuffer(int length)
    : pointer = calloc<Float>(length),
      _kept = Float32List(length) {
    _freed.attach(this, pointer.address);
  }

  /// Where the library writes.
  final Pointer<Float> pointer;
  final Float32List _kept;

  /// The first [count] floats, copied out: the library's memory may move.
  /// Good until the next read.
  Float32List read(int count) {
    _kept.setRange(0, count, pointer.asTypedList(count));
    return Float32List.sublistView(_kept, 0, count);
  }
}

/// Room for [length] handles that the library writes and Dart reads.
final class HandleBuffer {
  /// Room for [length] handles.
  HandleBuffer(int length)
    : pointer = calloc<Int64>(length),
      _kept = newHandles(length) {
    _freed.attach(this, pointer.address);
  }

  /// Where the library writes.
  final Pointer<Int64> pointer;
  final List<int> _kept;

  /// The first [count] handles, copied out. Good until the next read.
  List<int> read(int count) {
    for (var i = 0; i < count; i++) {
      _kept[i] = pointer[i];
    }
    return firstHandles(_kept, count);
  }
}
