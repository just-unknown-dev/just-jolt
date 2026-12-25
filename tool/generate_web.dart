// Writes the web's side of the bindings from the native side's:
//
//     dart tool/generate_web.dart
//
// It reads lib/src/native/bindings.g.dart (made by ffigen) and writes
//
// - lib/src/web/bindings.g.dart: the same functions, structs and constants
//   over the WebAssembly library (assets/just_jolt.wasm in lib/) and its
//   memory;
// - src/web/jj_web.g.cpp: a function taking and returning doubles for each
//   one with a 64-bit integer, which JavaScript only passes as a BigInt, and
//   checks that every struct is laid out as the Dart side reads it;
// - src/web/exports.g.txt: what the library exports.
//
// Run it after ffigen, then build the library again (tool/build_web.dart).

import 'dart:io';

/// Functions the web leaves out: two call back into Dart, and one is only in
/// the dev flavour, which the web has none of.
const _skipped = {
  'JPH_Shape_CastRay2',
  'JPH_Shape_CollidePoint2',
  'JPH_Shape_Draw',
};

/// A NativeFinalizer's callback: Dart calls what it does itself.
const _finalize = 'jj_world_finalize';

Future<void> main() async {
  final root = Directory.fromUri(Platform.script.resolve('../'));
  for (final MapEntry(key: path, value: text) in generateWeb(root).entries) {
    final file = File.fromUri(root.uri.resolve(path))
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(text);
    if (path.endsWith('.dart')) {
      await Process.run(Platform.resolvedExecutable, ['format', file.path]);
    }
    stdout.writeln(path);
  }
}

/// The files made from the bindings of the package at [root], by path.
Map<String, String> generateWeb(Directory root) {
  final source = File.fromUri(
    root.uri.resolve('lib/src/native/bindings.g.dart'),
  ).readAsStringSync().replaceAll('\r\n', '\n');
  final functions = _functions(source);
  final structs = _structs(source);
  return {
    'lib/src/web/bindings.g.dart': _dart(source, functions, structs),
    'src/web/jj_web.g.cpp': _cpp(functions, structs),
    'src/web/exports.g.txt': _exports(functions),
  };
}

// ---- Reading ----------------------------------------------------------------

/// A native type as the bindings name it, without `ffi.`.
final class _Type {
  _Type(String text) : name = text.replaceAll('ffi.', '').trim();

  final String name;

  bool get isPointer => name.startsWith('Pointer<');
  bool get isWide => name == 'Int64' || name == 'Uint64';

  /// joltc's plain 32-bit names (JPH_BodyID, JPH_Color, …) are unsigned.
  bool get isUnsigned =>
      name == 'Uint32' || name == 'Uint8' || name.startsWith('JPH_');

  /// Its Dart type.
  String get dart => switch (name) {
    'Void' => 'void',
    'Bool' => 'bool',
    'Float' || 'Double' => 'double',
    _ when isPointer => name,
    _ => 'int',
  };

  /// Its type where JavaScript and WebAssembly meet.
  String get wire => switch (name) {
    'Void' => 'void',
    'Float' || 'Double' || 'Int64' || 'Uint64' => 'double',
    _ => 'int',
  };

  /// [value] on its way to WebAssembly.
  String send(String value) => switch (name) {
    'Bool' => '$value ? 1 : 0',
    'Int64' || 'Uint64' => '$value.toDouble()',
    _ when isPointer => '$value.address',
    _ => value,
  };

  /// [value] as WebAssembly gave it.
  String receive(String value) => switch (name) {
    'Bool' => '$value != 0',
    'Int64' || 'Uint64' => '$value.toInt()',
    _ when isPointer => 'Pointer.fromAddress($value)',
    _ when isUnsigned => '$value & 0xFFFFFFFF',
    _ => value,
  };
}

final class _Function {
  _Function(this.name, this.docs, this.result, this.parameters);

  final String name;
  final String docs;
  final _Type result;
  final List<(_Type, String)> parameters;

  bool get isWide => result.isWide || parameters.any((p) => p.$1.isWide);

  /// What the library exports it as.
  String get export => isWide ? 'jjw_$name' : name;
}

/// [text] split at the commas outside `<>` and `()`.
List<String> _split(String text) {
  final out = <String>[];
  var depth = 0, from = 0;
  for (var i = 0; i < text.length; i++) {
    switch (text[i]) {
      case '<' || '(' || '[':
        depth++;
      case '>' || ')' || ']':
        depth--;
      case ',' when depth == 0:
        out.add(text.substring(from, i));
        from = i + 1;
    }
  }
  out.add(text.substring(from));
  return [
    for (final part in out)
      if (part.trim().isNotEmpty) part.trim(),
  ];
}

const _docs = r'((?:[ ]*///[^\n]*\n)*)';

List<_Function> _functions(String source) {
  final pattern = RegExp(
    '$_docs@ffi\\.Native<\\s*([\\s\\S]*?)\\s*>\\([^)]*\\)\\s*'
    r'external ([\s\S]*?);\n',
  );
  final out = <_Function>[];
  for (final m in pattern.allMatches(source)) {
    final signature = m[2]!.replaceAll(RegExp(r'\s+'), ' ');
    final split = signature.indexOf(' Function(');
    final result = _Type(signature.substring(0, split));
    final types = _split(
      signature.substring(split + ' Function('.length, signature.length - 1),
    );
    final declared = m[3]!.replaceAll(RegExp(r'\s+'), ' ');
    final open = declared.indexOf('(');
    final name = declared.substring(0, open).split(' ').last;
    final names = [
      for (final p in _split(declared.substring(open + 1, declared.length - 1)))
        p.split(' ').last,
    ];
    if (names.length != types.length) throw StateError('$name: $types $names');
    if (_skipped.contains(name) || name == _finalize) continue;
    out.add(
      _Function(name, m[1]!, result, [
        for (var i = 0; i < types.length; i++) (_Type(types[i]), names[i]),
      ]),
    );
  }
  return out;
}

final class _Field {
  _Field(this.name, this.docs, this.type, this.count);

  final String name;
  final String docs;

  /// Its type, or its elements' when it is an array.
  final String type;

  /// How many elements, for an array; null otherwise.
  final int? count;
  late final int offset;
}

final class _Struct {
  _Struct(this.name, this.docs, this.fields);

  final String name;
  final String docs;
  final List<_Field> fields;
  late final int size;
  late final int alignment;
}

/// wasm32's size and alignment of a scalar.
int? _scalarSize(String type) => switch (type) {
  'Bool' || 'Uint8' || 'Int8' => 1,
  'Float' || 'Int32' || 'Uint32' => 4,
  'Int64' || 'Uint64' || 'Double' => 8,
  _ when type.startsWith('Pointer<') => 4,
  _ => null,
};

/// The bindings' other names for a type (`typedef JPH_BodyID = ffi.Uint32`).
Map<String, String> _aliases(String source) => {
  for (final m in RegExp(
    r'^typedef (JPH_\w+) = ((?:ffi\.)?\w+);',
    multiLine: true,
  ).allMatches(source))
    m[1]!: m[2]!.replaceAll('ffi.', ''),
};

List<_Struct> _structs(String source) {
  final aliases = _aliases(source);
  String real(String type) => aliases[type] ?? type;
  final structs = <_Struct>[];
  final pattern = RegExp(
    '${_docs}final class (\\w+) extends ffi\\.Struct \\{\\n([\\s\\S]*?)\\n\\}\\n',
  );
  final field = RegExp(
    '$_docs(?:  @([\\w.]+)\\((?:\\[(\\d+)\\])?\\)\\n)?'
    r'  external ([^;]+?) (\w+);',
  );
  for (final m in pattern.allMatches(source)) {
    structs.add(
      _Struct(m[2]!, m[1]!, [
        for (final f in field.allMatches(m[3]!))
          if (f[3] != null)
            _Field(
              f[5]!,
              f[1]!,
              real(
                f[4]!
                    .replaceAll('ffi.', '')
                    .replaceFirst('Array<', '')
                    .replaceFirst(RegExp(r'>$'), ''),
              ),
              int.parse(f[3]!),
            )
          else
            _Field(
              f[5]!,
              f[1]!,
              real((f[2] ?? f[4]!).replaceAll('ffi.', '')),
              null,
            ),
      ]),
    );
    final declared = RegExp(r'external ').allMatches(m[3]!).length;
    if (structs.last.fields.length != declared) {
      throw StateError(
        '${m[2]}: read ${structs.last.fields.length} of its '
        '$declared fields',
      );
    }
  }
  final byName = {for (final s in structs) s.name: s};
  final done = <_Struct>{};
  void lay(_Struct s) {
    if (!done.add(s)) return;
    var offset = 0, alignment = 1;
    for (final f in s.fields) {
      final inner = byName[f.type];
      if (inner != null) lay(inner);
      final size = inner?.size ?? _scalarSize(f.type);
      if (size == null) throw StateError('${s.name}.${f.name}: ${f.type}');
      final align = inner?.alignment ?? size;
      offset = (offset + align - 1) ~/ align * align;
      f.offset = offset;
      offset += size * (f.count ?? 1);
      if (align > alignment) alignment = align;
    }
    s
      ..size = (offset + alignment - 1) ~/ alignment * alignment
      ..alignment = alignment;
  }

  structs.forEach(lay);
  return structs;
}

// ---- Dart -------------------------------------------------------------------

String _dart(String source, List<_Function> functions, List<_Struct> structs) {
  final names = {for (final s in structs) s.name};
  final out = StringBuffer('''
// AUTO-GENERATED — do not edit.
// Regenerate with: dart tool/generate_web.dart
// ignore_for_file: type=lint, camel_case_types, non_constant_identifier_names, unused_field

/// The web's bindings: what lib/src/native/bindings.g.dart declares, over
/// the WebAssembly library and its memory.
library;

import 'dart:js_interop';

import 'library.dart';
import 'memory.dart';

/// The library's exports. A name starting with `jjw_` takes and returns its
/// 64-bit integers as doubles (src/web/jj_web.g.cpp).
extension type _Library(JSObject _) implements JSObject {
''');
  for (final f in functions) {
    final parameters = [
      for (final (type, name) in f.parameters) '${type.wire} $name',
    ].join(', ');
    out.writeln('  external ${f.result.wire} ${f.export}($parameters);');
  }
  out.writeln('}\n\n_Library get _lib => _Library(joltExports);\n');

  for (final f in functions) {
    final parameters = [
      for (final (type, name) in f.parameters) '${type.dart} $name',
    ].join(', ');
    final call =
        '_lib.${f.export}('
        '${[for (final (type, name) in f.parameters) type.send(name)].join(', ')})';
    out.write(
      '${f.docs}${f.result.dart} ${f.name}($parameters) => '
      '${f.result.receive(call)};\n\n',
    );
  }

  out.write('''
/// The world a finalizer's token names goes. (Not one of the library's: its
/// tokens are pointers, too small for a handle here.)
void $_finalize(Pointer<Void> token) => jj_world_destroy(token.address);

const addresses = _SymbolAddresses();

/// Stand-ins for the native functions' addresses, which only a
/// [NativeFinalizer] understands.
class _SymbolAddresses {
  const _SymbolAddresses();
  Pointer<NativeFunction<Void Function(Pointer<Void>)>> get jj_shape_release =>
      const Pointer.fromAddress(shapeReleaseCallback);
  Pointer<NativeFunction<Void Function(Pointer<Void>)>> get $_finalize =>
      const Pointer.fromAddress(worldFinalizeCallback);
}

/// Every struct's size in the library's memory.
const structSizes = <Type, int>{
${[for (final s in structs) '  ${s.name}: ${s.size},'].join('\n')}
};

''');

  for (final s in structs) {
    out.write('${s.docs}final class ${s.name} extends Struct {\n');
    out.write('  /// The one at [address] in the library\'s memory.\n');
    out.write('  const ${s.name}.at(super.address);\n');
    for (final f in s.fields) {
      final at = f.offset == 0 ? 'address' : 'address + ${f.offset}';
      out.write('\n${f.docs}');
      if (f.count != null) {
        out.write('  Array<${f.type}> get ${f.name} => Array.at($at);\n');
        continue;
      }
      if (names.contains(f.type)) {
        out.write('  ${f.type} get ${f.name} => ${f.type}.at($at);\n');
        continue;
      }
      if (f.type.startsWith('Pointer<')) {
        out.write(
          '  ${f.type} get ${f.name} => Pointer.fromAddress(loadUint32($at));\n'
          '  set ${f.name}(${f.type} value) => '
          'storeUint32($at, value.address);\n',
        );
        continue;
      }
      final type = _Type(f.type).dart;
      final kind = f.type == 'Uint64' ? 'Int64' : f.type;
      out.write(
        '  $type get ${f.name} => load$kind($at);\n'
        '  set ${f.name}($type value) => store$kind($at, value);\n',
      );
    }
    out.write('''
}

extension ${s.name}Pointer on Pointer<${s.name}> {
  ${s.name} get ref => ${s.name}.at(address);
  ${s.name} operator [](int index) => ${s.name}.at(address + index * ${s.size});
  Pointer<${s.name}> operator +(int offset) => Pointer.fromAddress(address + offset * ${s.size});
}

extension ${s.name}Array on Array<${s.name}> {
  ${s.name} operator [](int index) => ${s.name}.at(address + index * ${s.size});
}

''');
  }

  // The rest is the same on every platform: opaque types, other names,
  // enums and constants.
  for (final m in RegExp(
    r'^final class (\w+) extends ffi\.Opaque \{\}',
    multiLine: true,
  ).allMatches(source)) {
    out.writeln('final class ${m[1]} extends Opaque {}');
  }
  out.writeln();
  for (final m in RegExp(
    r'^typedef \w+ = (?:ffi\.)?\w+;',
    multiLine: true,
  ).allMatches(source)) {
    out.writeln(m[0]!.replaceAll('ffi.', ''));
  }
  out.writeln();
  for (final m in RegExp(
    '$_docs^abstract class \\w+ \\{\\n[\\s\\S]*?\\n\\}\\n',
    multiLine: true,
  ).allMatches(source)) {
    out.writeln(m[0]);
  }
  for (final m in RegExp(
    r'^const int \w+ = [^;]+;',
    multiLine: true,
  ).allMatches(source)) {
    out.writeln(m[0]);
  }
  return out.toString();
}

// ---- C++ --------------------------------------------------------------------

String _cType(_Type type) => switch (type.name) {
  'Void' => 'void',
  'Bool' => 'bool',
  'Float' => 'float',
  'Int32' => 'int32_t',
  'Uint32' => 'uint32_t',
  'Uint8' => 'uint8_t',
  'Int64' || 'Uint64' => 'double',
  _ when type.isPointer => 'void*',
  _ => 'uint32_t',
};

String _cpp(List<_Function> functions, List<_Struct> structs) {
  final out = StringBuffer('''
// AUTO-GENERATED - do not edit.
// Regenerate with: dart tool/generate_web.dart
//
// Only in the web's library (tool/build_web.dart).
//
// JavaScript passes a 64-bit integer to WebAssembly as a BigInt. Here every
// handle fits the 53 bits a double holds exactly (jj_capi.cpp, "Handles"),
// so each function with one gets a twin that takes and returns doubles.

#include <cstddef>
#include <cstdint>

#include "jj.h"

namespace {

/// A pointer parameter, as whatever pointer the function takes.
struct Any {
  void* p;
  template <typename T>
  operator T*() const { return static_cast<T*>(p); }
};

}  // namespace

extern "C" {

''');
  for (final f in functions.where((f) => f.isWide)) {
    final parameters = [
      for (final (type, name) in f.parameters) '${_cType(type)} $name',
    ].join(', ');
    final arguments = [
      for (final (type, name) in f.parameters)
        type.isWide
            ? type.name == 'Int64'
                  ? 'int64_t($name)'
                  : 'uint64_t(int64_t($name))'
            : type.isPointer
            ? 'Any{$name}'
            : name,
    ].join(', ');
    final call = '${f.name}($arguments)';
    final body = f.result.name == 'Void'
        ? call
        : f.result.isWide
        ? 'return double(int64_t($call))'
        : f.result.isPointer
        ? 'return (void*)$call'
        : 'return $call';
    out.writeln('${_cType(f.result)} ${f.export}($parameters) { $body; }');
  }
  out.writeln('\n}  // extern "C"\n');
  out.writeln('// The layouts lib/src/web/bindings.g.dart reads and writes.');
  for (final s in structs) {
    out.writeln('static_assert(sizeof(${s.name}) == ${s.size}, "${s.name}");');
    for (final f in s.fields) {
      out.writeln(
        'static_assert(offsetof(${s.name}, ${f.name}) == ${f.offset}, '
        '"${s.name}.${f.name}");',
      );
    }
  }
  return out.toString();
}

/// One name a line, with the underscore Emscripten wants before it.
String _exports(List<_Function> functions) => [
  for (final name in ['malloc', 'calloc', 'free']) '_$name\n',
  for (final f in functions) '_${f.export}\n',
].join();
