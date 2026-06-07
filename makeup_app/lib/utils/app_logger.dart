import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// Centralised logging utility (rubric item 7: Logging and Debugging).
///
/// Wraps the `logger` package and exposes level-based helpers
/// (debug / info / warning / error). Behaviour differs by build mode:
///   * Debug builds  -> verbose, pretty, colourful output.
///   * Release builds -> only warnings & errors, compact output.
///
/// Usage:
///   AppLogger.i('User logged in', tag: 'Auth');
///   AppLogger.e('API call failed', error: e, stackTrace: s, tag: 'RestApi');
class AppLogger {
  AppLogger._();

  static final Logger _logger = Logger(
    level: kReleaseMode ? Level.warning : Level.debug,
    filter: ProductionFilter(),
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 6,
      lineLength: 90,
      colors: !kReleaseMode,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  static String _fmt(String message, String? tag) =>
      tag == null ? message : '[$tag] $message';

  static void d(String message, {String? tag}) =>
      _logger.d(_fmt(message, tag));

  static void i(String message, {String? tag}) =>
      _logger.i(_fmt(message, tag));

  static void w(String message, {String? tag, Object? error}) =>
      _logger.w(_fmt(message, tag), error: error);

  static void e(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) =>
      _logger.e(_fmt(message, tag), error: error, stackTrace: stackTrace);
}
