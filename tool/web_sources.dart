import 'dart:io';

/// Where [webSources] of the shipped library is kept.
const webSourcesFile = 'src/web/built_from.g.txt';

/// A number for everything the web's library is built from: C++ sources, the
/// exports and the build's own script, in the package at [root]. tool/
/// build_web.dart writes it down with the library, and a test compares it, so
/// a library older than its sources is noticed.
String webSources(Directory root) {
  final files = [
    for (final file in Directory.fromUri(
      root.uri.resolve('src/'),
    ).listSync(recursive: true).whereType<File>())
      if (!file.path.endsWith('built_from.g.txt')) file.path,
    root.uri.resolve('tool/build_web.dart').toFilePath(),
  ];
  // The same path and text on every machine: from the package, with /, and
  // without what git makes of line ends.
  final from = root.uri.toFilePath().length;
  final named = {
    for (final path in files) path.substring(from).replaceAll(r'\', '/'): path,
  };
  var a = 0x811C9DC5, b = 0x1234567;
  void add(int byte) {
    a = ((a ^ byte) * 0x01000193) & 0xFFFFFFFF;
    b = ((b + byte) * 0x01000193 + 1) & 0xFFFFFFFF;
  }

  for (final name in named.keys.toList()..sort()) {
    name.codeUnits.forEach(add);
    for (final byte in File(named[name]!).readAsBytesSync()) {
      if (byte != 13) add(byte);
    }
  }
  return '${a.toRadixString(16)}-${b.toRadixString(16)}';
}
