# Profiling Guide (Rubric item 6)

This document covers how Glam AI is profiled, the in‑app instrumentation that
was added, and the optimizations made.

---

## 1. In‑app instrumentation

`lib/utils/performance_monitor.dart` wraps `dart:developer` Timeline events so
expensive operations appear as **named slices** in the DevTools timeline and log
their wall‑clock duration in debug builds.

Instrumented hot paths:

- `app_startup_begin` / `app_startup_ready` — instant markers in `main.dart`
  bracketing service initialization.
- `BeautyApi.fetchProducts` — the REST API network + JSON parse
  (`services/beauty_product_service.dart`), traced with `traceAsync`.
- `computeWellnessScore` — heavy CPU work is moved **off** the UI thread with
  `compute()` (`services/isolate_tasks.dart`), so it never blocks frames.

Example usage:

```dart
final products = await PerformanceMonitor.traceAsync(
  'BeautyApi.fetchProducts',
  () => api.fetch(),
);
```

---

## 2. How to profile with Flutter DevTools

1. Run in **profile mode** (release‑like performance, profiling enabled):
   ```bash
   flutter run --profile
   ```
2. Open **DevTools** (the URL is printed in the console, or via the IDE’s
   “Open DevTools” / “Dart DevTools” action).
3. **Performance tab** → enable “Track Widget Builds”. Interact with the app
   (open Beauty Shop, scroll the product list). You will see our named slices
   (`BeautyApi.fetchProducts`, `app_startup_*`) and per‑frame build/raster times.
   - Target: frames under the 16ms (60fps) line. Look for red “jank” bars.
4. **CPU Profiler** → record while opening the Health Log result screen to see
   that `computeWellnessScore` runs on a **separate isolate**, keeping the UI
   isolate idle.
5. **Memory tab** → take heap snapshots before/after navigating to watch for
   leaks (e.g. ensure controllers are disposed).
6. **Network tab** (or our `[BeautyApi]` logs) → inspect REST API latency.

> Suggested screenshots to include in your report: (a) Performance timeline
> showing `BeautyApi.fetchProducts`, (b) CPU profiler showing the compute
> isolate during wellness analysis, (c) a clean 60fps frame chart while
> scrolling the product list.

---

## 3. Optimizations applied

- **Threading:** moved the heavy wellness computation to a background isolate
  via `compute()` so the UI thread stays at 60fps during analysis.
- **`const` widgets:** widespread use of `const` constructors (e.g. icons,
  paddings, text) to skip unnecessary rebuilds.
- **Lazy lists:** product catalog and chat use `ListView.builder` (lazy item
  construction) rather than building all children eagerly.
- **Image caching:** `cached_network_image` caches product images to avoid
  re‑downloading on scroll.
- **Network resilience:** REST calls have timeouts + graceful fallback, so a
  slow network never hangs the UI.
- **Release logging:** `AppLogger` drops to warning/error level in release
  builds (`kReleaseMode`), removing debug‑log overhead in production.

---

## 4. Quick checklist

- [ ] `flutter run --profile`
- [ ] DevTools → Performance → reproduce + screenshot named slices
- [ ] DevTools → CPU Profiler → confirm `compute()` isolate
- [ ] Note frame times before/after scrolling the catalog
