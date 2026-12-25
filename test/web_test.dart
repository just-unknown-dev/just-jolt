// What only the web has: the library is a file to load. Compiled to
// JavaScript and to WebAssembly: `dart test -p chrome` (add
// `--compiler dart2wasm`). The other files run here too.

@TestOn('browser')
library;

import 'dart:typed_data';

import 'package:just_jolt/ffi.dart';
import 'package:just_jolt/memory.dart';
import 'package:test/test.dart';

void main() {
  // In this order: Jolt loads once.
  test('before it is loaded, Jolt says so, and nothing throws', () {
    expect(Jolt.unsupportedReason, isNull);
    expect(Jolt.start(), contains('Jolt.load()'));
    expect(Jolt.isAvailable, isFalse);
    expect(Jolt.version, isNull);
    expect(Jolt.hasDebugRenderer, isFalse);
    expect(Jolt.liveWorlds, 0);
    Jolt.destroyAll();
    expect(() => jj_version(), throwsStateError);
  });

  test('a file that is no library gives the reason, from then on', () async {
    final reason = await Jolt.load(read: () async => Uint8List(8));
    expect(reason, contains('did not load'));
    expect(Jolt.start(), reason);
    expect(Jolt.isAvailable, isFalse);
  });

  test('bytes that cannot be read are fetched from next to the page, and it '
      'loads once', () async {
    final both = [
      Jolt.load(read: () async => throw StateError('no such file')),
      Jolt.load(),
    ];
    expect(await Future.wait(both), [null, null]);
    expect(await Jolt.load(read: () => throw StateError('read again')), isNull);
    expect(Jolt.isAvailable, isTrue);
    expect(Jolt.version, '5.6.0');
    expect(Jolt.hasDebugRenderer, isFalse);
  });

  test('memory is still read and written after it has grown', () {
    using((arena) {
      final before = arena<Float>(2)..[1] = 1.5;
      final handle = arena<Int64>()..value = 0x1FFFFFFFFFFFFF;
      // Twice the 32 MB it starts with.
      final large = calloc<Uint8>(64 << 20);
      large[(64 << 20) - 1] = 7;
      expect(large[(64 << 20) - 1], 7);
      expect(before[1], 1.5);
      expect(handle.value, 0x1FFFFFFFFFFFFF);
      calloc.free(large);
    });
  });

  test('64-bit integers keep 53 bits, whatever their sign', () {
    using((arena) {
      final p = arena<Int64>();
      for (final value in [0, 1, -1, 4294967296, -4294967297, 1 << 31]) {
        p.value = value;
        expect(p.value, value);
      }
    });
  });

  test('a world of the most bodies and a mesh fits', () {
    using((arena) {
      final s = arena<JJ_WorldSettings>();
      s.ref.maxBodies = 65536;
      final world = jj_world_create(s);
      expect(world, isNot(0));
      expect(jj_world_step(world, 1 / 60, 1), 0);
      jj_world_destroy(world);
    });
  });
}
