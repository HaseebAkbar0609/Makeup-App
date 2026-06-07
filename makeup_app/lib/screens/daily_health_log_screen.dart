import 'package:flutter/material.dart';
import 'health_data_chart_screen.dart';
import '../theme/app_theme.dart';
import 'favorites_screen.dart';
import 'settings_screen.dart';

class DailyHealthLogScreen extends StatefulWidget {
  const DailyHealthLogScreen({super.key});

  @override
  State<DailyHealthLogScreen> createState() => _DailyHealthLogScreenState();
}

class _DailyHealthLogScreenState extends State<DailyHealthLogScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
  }

  final List<Widget> _pages = [
    const _HealthLogContent(),
    const FavoritesScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: AppTheme.primary,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    switch (_currentIndex) {
      case 1:
        return AppBar(
          title: const Text('Favorite Looks', style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
        );
      case 2:
        return AppBar(
          title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
        );
      default:
        return AppBar(
          title: const Text('Health Tracking', style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
        );
    }
  }
}

class _HealthLogContent extends StatefulWidget {
  const _HealthLogContent();

  @override
  State<_HealthLogContent> createState() => _HealthLogContentState();
}

class _HealthLogContentState extends State<_HealthLogContent> {
  final _formKey = GlobalKey<FormState>();

  double _waterIntake = 2.0;
  double _sleepDuration = 8.0;
  double _stressLevel = 3.0;
  double _exerciseDuration = 30.0;
  bool _skincareAdherence = false;
  double _nutritionQuality = 3.0;
  double _screenTime = 4.0;
  double _meditationMinutes = 0.0;
  double _skinHydration = 3.0;
  bool _sunProtection = false;
  double _vitaminIntake = 3.0;
  bool _hairCareRoutine = false;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final healthData = {
        'Water': _waterIntake,
        'Sleep': _sleepDuration,
        'Stress': _stressLevel,
        'Exercise': _exerciseDuration,
        'Skincare': _skincareAdherence ? 1.0 : 0.0,
        'Nutrition': _nutritionQuality,
        'ScreenTime': _screenTime,
        'Meditation': _meditationMinutes,
        'SkinHydration': _skinHydration,
        'SunProtection': _sunProtection ? 1.0 : 0.0,
        'Vitamins': _vitaminIntake,
        'HairCare': _hairCareRoutine ? 1.0 : 0.0,
      };

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HealthDataChartScreen(data: healthData),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Water Intake: ${_waterIntake.toStringAsFixed(1)} L'),
            Slider(
              value: _waterIntake,
              min: 0,
              max: 5,
              divisions: 10,
              label: _waterIntake.toStringAsFixed(1),
              onChanged: (value) {
                setState(() {
                  _waterIntake = value;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Sleep Duration: ${_sleepDuration.toStringAsFixed(1)} hours'),
            Slider(
              value: _sleepDuration,
              min: 0,
              max: 12,
              divisions: 24,
              label: _sleepDuration.toStringAsFixed(1),
              onChanged: (value) {
                setState(() {
                  _sleepDuration = value;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Stress Level: ${_stressLevel.toInt()}'),
            Slider(
              value: _stressLevel,
              min: 1,
              max: 5,
              divisions: 4,
              label: _stressLevel.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  _stressLevel = value;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Exercise Duration: ${_exerciseDuration.toInt()} minutes'),
            Slider(
              value: _exerciseDuration,
              min: 0,
              max: 120,
              divisions: 12,
              label: _exerciseDuration.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  _exerciseDuration = value;
                });
              },
            ),
            SizedBox(height: 20),
            CheckboxListTile(
              title: Text('Followed Skincare Routine'),
              value: _skincareAdherence,
              onChanged: (value) {
                setState(() {
                  _skincareAdherence = value!;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Nutrition Quality: ${_nutritionQuality.toInt()}/5'),
            Slider(
              value: _nutritionQuality,
              min: 1,
              max: 5,
              divisions: 4,
              label: _nutritionQuality.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  _nutritionQuality = value;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Screen Time: ${_screenTime.toInt()} hours'),
            Slider(
              value: _screenTime,
              min: 0,
              max: 12,
              divisions: 12,
              label: _screenTime.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  _screenTime = value;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Meditation/Mindfulness: ${_meditationMinutes.toInt()} minutes'),
            Slider(
              value: _meditationMinutes,
              min: 0,
              max: 60,
              divisions: 12,
              label: _meditationMinutes.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  _meditationMinutes = value;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Skin Hydration: ${_skinHydration.toInt()}/5'),
            Slider(
              value: _skinHydration,
              min: 1,
              max: 5,
              divisions: 4,
              label: _skinHydration.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  _skinHydration = value;
                });
              },
            ),
            SizedBox(height: 20),
            CheckboxListTile(
              title: Text('Used Sun Protection'),
              value: _sunProtection,
              onChanged: (value) {
                setState(() {
                  _sunProtection = value!;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Vitamin Intake: ${_vitaminIntake.toInt()}/5'),
            Slider(
              value: _vitaminIntake,
              min: 1,
              max: 5,
              divisions: 4,
              label: _vitaminIntake.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  _vitaminIntake = value;
                });
              },
            ),
            SizedBox(height: 20),
            CheckboxListTile(
              title: Text('Followed Hair Care Routine'),
              value: _hairCareRoutine,
              onChanged: (value) {
                setState(() {
                  _hairCareRoutine = value!;
                });
              },
            ),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: _submit,
                child: Text('Log Data & View Chart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
