// The web's side is made from the native side by two scripts, by hand: this
// fails when one of them should have been run again.

@TestOn('vm')
library;

import 'dart:io';

import 'package:test/test.dart';

import '../tool/generate_web.dart';
import '../tool/web_sources.dart';

/// [text] without what formatting changes.
String _bare(String text) => text.replaceAll(RegExp(r'[\s,]'), '');

void main() {
  final root = Directory.current;

  test(
    "the web's bindings are the native ones' (dart tool/generate_web.dart)",
    () {
      for (final MapEntry(key: path, value: text) in generateWeb(
        root,
      ).entries) {
        expect(
          _bare(File(path).readAsStringSync()) == _bare(text),
          isTrue,
          reason: path,
        );
      }
    },
  );

  test("the web's library is built from these sources "
      '(dart tool/build_web.dart)', () {
    expect(File(webSourcesFile).readAsStringSync().trim(), webSources(root));
    expect(File('lib/assets/just_jolt.wasm').existsSync(), isTrue);
  });
}
