import 'dart:js_interop';
import 'dart:typed_data';

import 'bindings.g.dart';
import 'library.dart';

/// Jolt Physics in a browser: a WebAssembly library that [load] loads, with
/// one thread.
///
/// The class has the same members on every platform; here [start] can only
/// say yes once [load] is done.
abstract final class Jolt {
  /// Where the library is in this package: `packages/just_jolt/` stands for
  /// its `lib/`. A Flutter app has it in its assets under the same name.
  static const String webLibrary = 'packages/just_jolt/assets/just_jolt.wasm';

  static bool _loaded = false;
  static bool _started = false;
  static String? _failure;
  static Future<String?>? _loading;

  /// Why Jolt can never run here, or null when it can (once [load] is
  /// done). Every browser since 2023 can.
  static String? get unsupportedReason => browserReason;

  /// Loads the library and starts Jolt; null when it is ready, otherwise
  /// why it is not. Calls after the first give the same answer, but a load
  /// that failed is tried again.
  ///
  /// [read] gives the library's bytes; without it, or where it throws, they
  /// are fetched from [webLibrary] next to the page, where Dart's own web
  /// tools serve them. ([workerThreads] is for other platforms.)
  static Future<String?> load({
    Future<Uint8List> Function()? read,
    int workerThreads = -1,
  }) => _loading ??= _load(read).then((reason) {
    if (reason != null) _loading = null;
    return reason;
  });

  static Future<String?> _load(Future<Uint8List> Function()? read) async {
    if (browserReason case final reason?) return reason;
    Object? unread;
    try {
      Uint8List bytes;
      try {
        bytes = await (read ?? _fetchLibrary)();
      } on Object catch (error) {
        if (read == null) rethrow;
        unread = error;
        bytes = await _fetchLibrary();
      }
      await loadLibrary(bytes);
      _loaded = true;
    } on Object catch (error) {
      return _failure = 'Jolt did not load: ${unread ?? error}';
    }
    return start();
  }

  /// Null when Jolt is ready, otherwise why it is not: here, that it is
  /// not loaded yet, or why it did not load. [workerThreads] is for other
  /// platforms.
  static String? start({int workerThreads = -1}) {
    if (browserReason case final reason?) return reason;
    if (!_loaded) {
      return _failure ??
          'Jolt is not loaded yet: on the web, await Jolt.load() first.';
    }
    if (_started) return null;
    if (!jj_init(1)) return 'Jolt did not initialise.';
    _started = true;
    return null;
  }

  /// Whether [start] succeeded.
  static bool get isAvailable => start() == null;

  /// Jolt's version, `major.minor.patch`; null when it is not available.
  static String? get version {
    if (!isAvailable) return null;
    final v = jj_version();
    return '${v >> 16}.${(v >> 8) & 0xFF}.${v & 0xFF}';
  }

  /// Always false here: the web has no dev flavour.
  static bool get hasDebugRenderer => isAvailable && jj_has_debug_renderer();

  /// How many of the library's worlds are alive (for leak checks).
  static int get liveWorlds => isAvailable ? jj_live_worlds() : 0;

  /// Destroys every world, whoever made it.
  static void destroyAll() {
    if (isAvailable) jj_destroy_all();
  }
}

extension type _Response._(JSObject _) implements JSObject {
  external bool get ok;
  external int get status;
  external JSPromise<JSArrayBuffer> arrayBuffer();
}

@JS('fetch')
external JSPromise<_Response> _fetch(String url);

Future<Uint8List> _fetchLibrary() async {
  final response = await _fetch(Jolt.webLibrary).toDart;
  if (!response.ok) {
    throw StateError('${Jolt.webLibrary}: status ${response.status}');
  }
  return (await response.arrayBuffer().toDart).toDart.asUint8List();
}
