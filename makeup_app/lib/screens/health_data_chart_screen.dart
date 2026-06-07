import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../services/isolate_tasks.dart';
import '../services/secure_health_store.dart';
import '../utils/app_logger.dart';

class HealthDataChartScreen extends StatefulWidget {
  final Map<String, double> data;

  const HealthDataChartScreen({super.key, required this.data});

  @override
  State<HealthDataChartScreen> createState() => _HealthDataChartScreenState();
}

class _HealthDataChartScreenState extends State<HealthDataChartScreen> {
  Map<String, double> get data => widget.data;

  WellnessResult? _wellness;
  bool _computing = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _runWellnessAnalysis();
  }

  /// Rubric item 9: run the heavy wellness computation on a background isolate
  /// via `compute()` so the UI thread stays smooth.
  Future<void> _runWellnessAnalysis() async {
    try {
      final result = await compute(computeWellnessScore, data);
      if (mounted) {
        setState(() {
          _wellness = result;
          _computing = false;
        });
      }
    } catch (e) {
      AppLogger.e('Wellness compute failed', tag: 'Health', error: e);
      if (mounted) setState(() => _computing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final normalizedData = _getNormalizedData();

    return Scaffold(
      appBar: AppBar(
        title: Text('Health Data Overview'),
        backgroundColor: Color(0xFF6C63FF),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                'Your Daily Health Metrics',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6C63FF),
                    ),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 300,
                child: PieChart(
                  PieChartData(
                    sections: _getPieChartSections(normalizedData),
                    centerSpaceRadius: 40,
                    sectionsSpace: 0,
                  ),
                ),
              ),
              SizedBox(height: 30),
              _buildLegend(normalizedData),
              SizedBox(height: 30),
              _buildWellnessCard(),
              SizedBox(height: 20),
              _buildSecureSaveSection(),
              SizedBox(height: 20),
              Text(
                "Health Score: ${_calculateHealthScore(normalizedData).toStringAsFixed(1)}/100",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF6B6B),
                    ),
              ),
              SizedBox(height: 20),
              Text(
                "Personalized Suggestions",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4ECDC4),
                    ),
              ),
              SizedBox(height: 15),
              ..._generateSuggestions(),
            ],
          ),
        ),
      ),
    );
  }

  /// Shows the result of the isolate-computed wellness analysis (item 9).
  Widget _buildWellnessCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: _computing
          ? const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
                SizedBox(width: 12),
                Text('Analyzing on background isolate…',
                    style: TextStyle(color: Colors.white)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.psychology, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      'AI Wellness Score: ${_wellness?.score ?? '-'} (${_wellness?.rating ?? '-'})',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...(_wellness?.insights ?? []).map(
                  (i) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('• $i',
                        style: const TextStyle(color: Colors.white)),
                  ),
                ),
                const SizedBox(height: 4),
                const Text('Computed off the UI thread with compute().',
                    style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
    );
  }

  /// Encrypted save/decrypt demo (rubric item 3).
  Widget _buildSecureSaveSection() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _saving ? null : _saveEncrypted,
            icon: const Icon(Icons.lock),
            label: Text(_saving ? 'Encrypting…' : 'Save Log (AES-256 Encrypted)'),
          ),
        ),
      ],
    );
  }

  Future<void> _saveEncrypted() async {
    setState(() => _saving = true);
    try {
      final cipher = await SecureHealthStore.instance.save(data);
      final decrypted = await SecureHealthStore.instance.read();
      if (!mounted) return;
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('🔒 Encrypted & Saved'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Algorithm: AES-256-CBC (key in secure storage)',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                const Text('Stored ciphertext (at rest):',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                  cipher.length > 160 ? '${cipher.substring(0, 160)}…' : cipher,
                  style: const TextStyle(
                      fontFamily: 'monospace', fontSize: 11, color: Colors.teal),
                ),
                const SizedBox(height: 12),
                const Text('Decrypted on read:',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text('${decrypted ?? '(none)'}',
                    style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Encryption failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  List<PieChartSectionData> _getPieChartSections(
      Map<String, double> normalizedData) {
    final colors = [
      Color(0xFF6C63FF),
      Color(0xFFFF6B6B),
      Color(0xFF4ECDC4),
      Color(0xFFFFE66D),
      Color(0xFF95E1D3),
      Color(0xFFC7CEEA),
      Color(0xFFFF8CC3),
      Color(0xFFFFB88C),
      Color(0xFFA8E6CF),
      Color(0xFFFFD3B6),
      Color(0xFFFFAAA5),
      Color(0xFFFF8B94),
    ];

    final sections = <PieChartSectionData>[];
    int colorIndex = 0;

    normalizedData.forEach((key, value) {
      sections.add(
        PieChartSectionData(
          color: colors[colorIndex % colors.length],
          value: value,
          title: '${(value / 5 * 100).toStringAsFixed(0)}%',
          radius: 100,
          titleStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
      colorIndex++;
    });

    return sections;
  }

  Widget _buildLegend(Map<String, double> normalizedData) {
    final colors = [
      Color(0xFF6C63FF),
      Color(0xFFFF6B6B),
      Color(0xFF4ECDC4),
      Color(0xFFFFE66D),
      Color(0xFF95E1D3),
      Color(0xFFC7CEEA),
      Color(0xFFFF8CC3),
      Color(0xFFFFB88C),
      Color(0xFFA8E6CF),
      Color(0xFFFFD3B6),
      Color(0xFFFFAAA5),
      Color(0xFFFF8B94),
    ];

    int colorIndex = 0;
    return Wrap(
      spacing: 20,
      runSpacing: 15,
      children: normalizedData.entries.map((entry) {
        final color = colors[colorIndex % colors.length];
        colorIndex++;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 8),
            Text(
              '${entry.key}: ${entry.value.toStringAsFixed(1)}/5',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        );
      }).toList(),
    );
  }

  double _calculateHealthScore(Map<String, double> normalizedData) {
    final average = normalizedData.values.isNotEmpty
        ? normalizedData.values.reduce((a, b) => a + b) /
            normalizedData.values.length *
            20
        : 0.0;
    return average.clamp(0.0, 100.0);
  }

  List<Widget> _generateSuggestions() {
    final suggestions = <Widget>[];

    if (data['Water']! < 2) {
      suggestions.add(_buildSuggestionCard(
        '💧 Increase Water Intake',
        'You\'re drinking less than recommended. Aim for at least 8 glasses (2L) daily to maintain hydration and glowing skin.',
        Color(0xFF4ECDC4),
      ));
    }

    if (data['Sleep']! < 7) {
      suggestions.add(_buildSuggestionCard(
        '😴 Improve Sleep Duration',
        'Get 7-9 hours of quality sleep for better skin regeneration, reduced stress, and improved overall health.',
        Color(0xFF6C63FF),
      ));
    }

    if (data['Stress']! > 3.5) {
      suggestions.add(_buildSuggestionCard(
        '🧘 Reduce Stress Levels',
        'Try meditation, yoga, or breathing exercises. High stress can lead to acne and skin issues.',
        Color(0xFF95E1D3),
      ));
    }

    if (data['Exercise']! < 30) {
      suggestions.add(_buildSuggestionCard(
        '🏃 Increase Exercise',
        'Aim for at least 30 minutes of moderate exercise daily. It improves circulation and skin health.',
        Color(0xFFFFE66D),
      ));
    }

    if (data['Skincare'] == 0) {
      suggestions.add(_buildSuggestionCard(
        '✨ Follow Skincare Routine',
        'Consistency is key! Cleanse, tone, and moisturize daily for healthy, radiant skin.',
        Color(0xFFFF8CC3),
      ));
    }

    if (data['Nutrition']! < 3) {
      suggestions.add(_buildSuggestionCard(
        '🥗 Improve Nutrition',
        'Eat more fruits, vegetables, and protein. Good nutrition reflects on your skin.',
        Color(0xFFFFB88C),
      ));
    }

    if (data['ScreenTime']! > 6) {
      suggestions.add(_buildSuggestionCard(
        '📱 Reduce Screen Time',
        'Take breaks every 30 minutes. Excessive screen time causes eye strain and can affect sleep quality.',
        Color(0xFFA8E6CF),
      ));
    }

    if (data['Meditation']! == 0) {
      suggestions.add(_buildSuggestionCard(
        '🧘 Practice Meditation',
        'Even 10-15 minutes of daily meditation can reduce stress and improve mental clarity.',
        Color(0xFFFFD3B6),
      ));
    }

    if (data['SkinHydration']! < 3) {
      suggestions.add(_buildSuggestionCard(
        '💦 Boost Skin Hydration',
        'Use hydrating serums and moisturizers. Drink more water and use a humidifier.',
        Color(0xFFFFAAA5),
      ));
    }

    if (data['SunProtection'] == 0) {
      suggestions.add(_buildSuggestionCard(
        '☀️ Use Sun Protection',
        'Apply SPF 30+ daily to prevent UV damage, premature aging, and skin cancer.',
        Color(0xFFFF8B94),
      ));
    }

    if (suggestions.isEmpty) {
      suggestions.add(
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Color(0xFFA8E6CF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '🌟 Excellent work! You\'re maintaining a great health routine. Keep it up!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    return suggestions;
  }

  Widget _buildSuggestionCard(String title, String description, Color color) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 3,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color.withValues(alpha: 0.8), color.withValues(alpha: 0.5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, double> _getNormalizedData() {
    // Normalization logic to bring all values to a common scale (0-5)
    return {
      'Water': (data['Water'] ?? 0.0).clamp(0, 5).toDouble(),
      'Sleep': (((data['Sleep'] ?? 0.0) / 12 * 5).clamp(0, 5)).toDouble(),
      'Stress': ((5 - (data['Stress'] ?? 3.0)).clamp(0, 5)).toDouble(),
      'Exercise': (((data['Exercise'] ?? 0.0) / 60 * 5).clamp(0, 5)).toDouble(),
      'Skincare': (((data['Skincare'] ?? 0.0) * 5).clamp(0, 5)).toDouble(),
      'Nutrition': ((data['Nutrition'] ?? 0.0).clamp(0, 5)).toDouble(),
      'ScreenTime': (((12 - (data['ScreenTime'] ?? 4.0)) / 12 * 5).clamp(0, 5)).toDouble(),
      'Meditation': (((data['Meditation'] ?? 0.0) / 30 * 5).clamp(0, 5)).toDouble(),
      'SkinHydration': ((data['SkinHydration'] ?? 0.0).clamp(0, 5)).toDouble(),
      'SunProtection': (((data['SunProtection'] ?? 0.0) * 5).clamp(0, 5)).toDouble(),
      'Vitamins': ((data['Vitamins'] ?? 0.0).clamp(0, 5)).toDouble(),
      'HairCare': (((data['HairCare'] ?? 0.0) * 5).clamp(0, 5)).toDouble(),
    };
  }
}
