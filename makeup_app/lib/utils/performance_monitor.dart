import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

import 'app_logger.dart';

/// Lightweight performance instrumentation (rubric item 6: Profiling).
///
/// Wraps `dart:developer` Timeline events so expensive operations show up as
/// named slices in the Flutter DevTools "Performance" / "Timeline" view, and
/// logs their wall-clock duration in debug builds.
///
/// Usage:
///   final data = await PerformanceMonitor.traceAsync('loadProducts', () => api.fetch());
///   final result = PerformanceMonitor.traceSync('heavyCalc', () => compute());
class PerformanceMonitor {
  PerformanceMonitor._();

  static const String _tag = 'Perf';

  /// Times a synchronous operation.
  static T traceSync<T>(String name, T Function() action) {
    final sw = Stopwatch()..start();
    developer.Timeline.startSync(name);
    try {
      return action();
    } finally {
      developer.Timeline.finishSync();
      sw.stop();
      if (!kReleaseMode) {
        AppLogger.d('$name took ${sw.elapsedMilliseconds}ms', tag: _tag);
      }
    }
  }

  /// Times an asynchronous operation. Uses an async Timeline task so it is
  /// correctly visualised even across await boundaries.
  static Future<T> traceAsync<T>(
    String name,
    Future<T> Function() action,
  ) async {
    final sw = Stopwatch()..start();
    final flow = developer.Flow.begin();
    developer.Timeline.startSync(name, flow: flow);
    try {
      final result = await action();
      return result;
    } finally {
      developer.Timeline.finishSync();
      developer.Timeline.startSync('$name:end', flow: developer.Flow.end(flow.id));
      developer.Timeline.finishSync();
      sw.stop();
      if (!kReleaseMode) {
        AppLogger.d('$name took ${sw.elapsedMilliseconds}ms', tag: _tag);
      }
    }
  }

  /// Emits an instantaneous marker (e.g. "app_first_frame") to the timeline.
  static void mark(String name) {
    developer.Timeline.instantSync(name);
    if (!kReleaseMode) {
      AppLogger.d('mark: $name', tag: _tag);
    }
  }
}
