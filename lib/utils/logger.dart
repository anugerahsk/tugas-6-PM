import 'package:flutter/foundation.dart';

/// Logger terstruktur. Log hanya tampil di mode debug.
///
/// Jangan mengirim token, password, PIN, atau data pribadi ke logger ini.
class Logger {
  static void _log(String level, String message) {
    if (kDebugMode) debugPrint('[$level] $message');
  }

  /// Informasi detail untuk debugging.
  static void debug(String message) => _log('DEBUG', message);

  /// Informasi jalannya aplikasi.
  static void info(String message) => _log('INFO', message);

  /// Kondisi yang perlu diperhatikan.
  static void warning(String message) => _log('WARNING', message);

  /// Kesalahan yang terjadi.
  static void error(String message) => _log('ERROR', message);
}
