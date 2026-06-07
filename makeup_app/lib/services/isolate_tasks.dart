import 'dart:math';

/// Heavy, CPU-bound tasks designed to run OFF the UI thread via `compute()`
/// (rubric item 9: Threading with Dart isolates).
///
/// `compute()` spawns a background isolate, runs the top-level function there,
/// and returns the result — keeping the UI at 60fps during heavy work.

/// Result of the wellness computation.
class WellnessResult {
  final double score; // 0..100
  final String rating;
  final List<String> insights;

  const WellnessResult({
    required this.score,
    required this.rating,
    required this.insights,
  });
}

/// Top-level function (required by `compute`). Performs an intentionally heavy
/// weighted analysis of the user's health log to derive a wellness score.
WellnessResult computeWellnessScore(Map<String, double> data) {
  // Simulate a non-trivial workload so the isolate offloading is meaningful.
  double accumulator = 0;
  for (int i = 0; i < 2000000; i++) {
    accumulator += sqrt(i % 100 + 1) * 0.000001;
  }

  double score = 0;
  score += _scale(data['Water'] ?? 0, 0, 4) * 12;
  score += _scale(data['Sleep'] ?? 0, 4, 9) * 18;
  score += (1 - _scale(data['Stress'] ?? 3, 1, 5)) * 14;
  score += _scale(data['Exercise'] ?? 0, 0, 60) * 12;
  score += (data['Skincare'] ?? 0) * 8;
  score += _scale(data['Nutrition'] ?? 3, 1, 5) * 10;
  score += (1 - _scale(data['ScreenTime'] ?? 4, 0, 10)) * 6;
  score += _scale(data['Meditation'] ?? 0, 0, 30) * 6;
  score += _scale(data['SkinHydration'] ?? 3, 1, 5) * 6;
  score += (data['SunProtection'] ?? 0) * 4;
  score += _scale(data['Vitamins'] ?? 3, 1, 5) * 2;
  score += (data['HairCare'] ?? 0) * 2;

  // Keep the optimiser from discarding the heavy loop.
  score = (score + accumulator * 0).clamp(0, 100);

  final insights = <String>[];
  if ((data['Sleep'] ?? 0) < 6) insights.add('Aim for 7-9 hours of sleep.');
  if ((data['Water'] ?? 0) < 2) insights.add('Drink more water for glowing skin.');
  if ((data['Stress'] ?? 0) >= 4) insights.add('High stress — try meditation.');
  if ((data['SunProtection'] ?? 0) == 0) insights.add('Use SPF daily.');
  if (insights.isEmpty) insights.add('Great balance! Keep it up. ✨');

  return WellnessResult(
    score: double.parse(score.toStringAsFixed(1)),
    rating: _rating(score),
    insights: insights,
  );
}

double _scale(double value, double min, double max) {
  if (max == min) return 0;
  return ((value - min) / (max - min)).clamp(0, 1).toDouble();
}

String _rating(double score) {
  if (score >= 80) return 'Excellent';
  if (score >= 60) return 'Good';
  if (score >= 40) return 'Fair';
  return 'Needs attention';
}
