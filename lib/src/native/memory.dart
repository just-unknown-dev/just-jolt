import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';

export 'dart:ffi'
    show
        AllocatorAlloc,
        Array,
        Finalizable,
        Float,
        FloatArray,
        FloatPointer,
        Int32,
        Int64,
        Int64Pointer,
        NativeFinalizer,
        NativeFunction,
        NativeType,
        Opaque,
        Pointer,
        Struct,
        StructArray,
        StructPointer,
        Uint32,
        Uint32Array,
        Uint32Pointer,
        Uint8,
        Uint8Pointer,
        Void,
        nullptr,
        sizeOf;
export 'package:ffi/ffi.dart' show Arena, calloc, using;

/// The upper part of [handle], which every body, joint and character handle
/// of a world shares (`jj_world_handle_tag`).
int handleTag(int handle) => handle >>> 32;

/// The lower 32 bits of [handle]: for a body, Jolt's own id.
int handleId(int handle) => handle & 0xFFFFFFFF;

/// A list for [length] handles, all 0.
List<int> newHandles(int length) => Int64List(length);

/// The first [count] of [handles] (made by [newHandles]), without copying.
List<int> firstHandles(List<int> handles, int count) =>
    Int64List.sublistView(handles as Int64List, 0, count);

/// Room for [length] floats that the library writes and Dart reads. Freed
/// with the last view of it.
final class FloatBuffer {
  /// Room for [length] floats.
  FloatBuffer(int length) : pointer = calloc<Float>(length) {
    _view = pointer.asTypedList(
      length,
      finalizer: calloc.nativeFree,
      token: pointer.cast(),
    );
  }

  /// Where the library writes.
  final Pointer<Float> pointer;
  late final Float32List _view;

  /// The first [count] floats: good until the library next writes here.
  Float32List read(int count) => Float32List.sublistView(_view, 0, count);
}

/// Room for [length] handles that the library writes and Dart reads. Freed
/// with the last view of it.
final class HandleBuffer {
  /// Room for [length] handles.
  HandleBuffer(int length) : pointer = calloc<Int64>(length) {
    _view = pointer.asTypedList(
      length,
      finalizer: calloc.nativeFree,
      token: pointer.cast(),
    );
  }

  /// Where the library writes.
  final Pointer<Int64> pointer;
  late final Int64List _view;

  /// The first [count] handles: good until the library next writes here.
  List<int> read(int count) => Int64List.sublistView(_view, 0, count);
}
