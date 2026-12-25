// Builds the web's library, lib/assets/just_jolt.wasm, with Emscripten:
//
//     dart tool/build_web.dart [path to Emscripten's folder]
//
// The folder holds em++.py (`<emsdk>/upstream/emscripten`); without one it is
// taken from the EMSCRIPTEN environment variable. The library is built once,
// by whoever changes src/, and shipped in the package: apps need no
// Emscripten.
//
// One thread (threads need a page that is cross-origin isolated), SIMD (every
// browser since 2023), no JavaScript of Emscripten's own: Dart loads the
// file and gives it the few functions it imports (lib/src/web/library.dart).

import 'dart:io';

import '../hook/build.dart' show joltSources, unityFiles, writeUnityFiles;
import 'web_sources.dart';

Future<void> main(List<String> args) async {
  final emscripten = args.isNotEmpty
      ? args.first
      : Platform.environment['EMSCRIPTEN'];
  if (emscripten == null || !File('$emscripten/em++.py').existsSync()) {
    stderr.writeln('Where is Emscripten? No em++.py in: $emscripten');
    exit(64);
  }
  final python = Platform.isWindows ? 'python' : 'python3';
  final root = Directory.fromUri(Platform.script.resolve('../'));
  String path(String relative) => root.uri.resolve(relative).toFilePath();

  final build = Directory(path('build/web'))..createSync(recursive: true);
  final cmake = File(path('src/jolt/Jolt/Jolt.cmake')).readAsStringSync();
  final sources = [
    ...writeUnityFiles(
      Directory(path('build/web/unity')),
      unityFiles(joltSources(cmake)),
    ),
    path('src/jj/jj_capi.cpp'),
    path('src/web/jj_web.g.cpp'),
  ];

  // The same defines and flags as the native build (hook/build.dart): Jolt
  // aborts when the parts of a library disagree.
  final compile = [
    '-std=c++17',
    '-O3',
    '-DNDEBUG',
    '-DJPH_OBJECT_LAYER_BITS=32',
    '-fno-rtti',
    '-fno-exceptions',
    // Jolt has no WebAssembly intrinsics; Emscripten turns its SSE ones into
    // WebAssembly's, whatever the machine.
    '-msimd128',
    '-msse4.2',
    '-I${path('src/jolt')}',
    '-I${path('src/joltc')}',
    '-I${path('src/jj')}',
  ];

  Future<void> emcc(List<String> arguments) async {
    final run = await Process.run(python, [
      '$emscripten/em++.py',
      ...arguments,
    ]);
    if (run.exitCode == 0) return;
    stderr
      ..writeln(run.stdout)
      ..writeln(run.stderr);
    exit(1);
  }

  // Two at a time: a unity file takes about a gigabyte to compile.
  final objects = <String>[];
  final waiting = [...sources];
  Future<void> work() async {
    while (waiting.isNotEmpty) {
      final source = waiting.removeAt(0);
      final name = Uri.file(source).pathSegments.last;
      final object = '${build.path}/$name.o';
      objects.add(object);
      final watch = Stopwatch()..start();
      await emcc([...compile, '-c', source, '-o', object]);
      stdout.writeln('$name ${watch.elapsedMilliseconds / 1000} s');
    }
  }

  await Future.wait([work(), work()]);

  final out = File(path('lib/assets/just_jolt.wasm'));
  out.parent.createSync(recursive: true);
  await emcc([
    ...objects..sort(),
    '-O3',
    '-msimd128',
    '--no-entry',
    '-sSTANDALONE_WASM=1',
    '-sEXPORTED_FUNCTIONS=@${path('src/web/exports.g.txt')}',
    '-sALLOW_MEMORY_GROWTH=1',
    '-sINITIAL_MEMORY=32MB',
    // Addresses stay below 2^31, so Dart need not mind their sign.
    '-sMAXIMUM_MEMORY=2GB',
    '-sSTACK_SIZE=1MB',
    '-sFILESYSTEM=0',
    '-o',
    out.path,
  ]);
  File(path(webSourcesFile)).writeAsStringSync('${webSources(root)}\n');
  stdout.writeln('${out.path}: ${out.lengthSync()} bytes');
}
