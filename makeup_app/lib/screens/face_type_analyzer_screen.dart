import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer_util.dart';
import 'face_type_results_screen.dart';

class FaceTypeAnalyzerScreen extends StatefulWidget {
  const FaceTypeAnalyzerScreen({super.key});

  @override
  State<FaceTypeAnalyzerScreen> createState() => _FaceTypeAnalyzerScreenState();
}

class _FaceTypeAnalyzerScreenState extends State<FaceTypeAnalyzerScreen> {
  int _currentIndex = 0;
  int _currentQuestion = 0;
  final Map<String, String> _answers = {};
  bool _showResults = false;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What is your face shape?',
      'options': ['Round', 'Square', 'Oval', 'Heart', 'Oblong', 'Diamond'],
      'key': 'face_shape'
    },
    {
      'question': 'What type are your eyes?',
      'options': ['Almond', 'Round', 'Hooded', 'Deep-set', 'Monolid', 'Upturned'],
      'key': 'eye_type'
    },
    {
      'question': 'What type are your lips?',
      'options': ['Full', 'Thin', 'Heart-shaped', 'Downturned', 'Upturned', 'Uneven'],
      'key': 'lip_type'
    },
    {
      'question': 'What is your eyebrow type?',
      'options': ['Straight', 'Arched', 'Rounded', 'Angled', 'Soft', 'High'],
      'key': 'eyebrow_type'
    },
    {
      'question': 'What is your cheekbone type?',
      'options': ['High', 'Low', 'Prominent', 'Rounded', 'Flat', 'Angular'],
      'key': 'cheekbone_type'
    },
    {
      'question': 'What is your skin tone?',
      'options': ['Fair', 'Light', 'Medium', 'Olive', 'Deep', 'Dark'],
      'key': 'skin_tone'
    },
    {
      'question': 'What is your undertone?',
      'options': ['Warm', 'Cool', 'Neutral', 'Golden', 'Red', 'Pink'],
      'key': 'undertone'
    },
    {
      'question': 'What is your skin texture?',
      'options': ['Smooth', 'Textured', 'Dry', 'Oily', 'Combination', 'Sensitive'],
      'key': 'skin_texture'
    },
    {
      'question': 'Do you have acne or scars?',
      'options': ['Yes, significant', 'Yes, mild', 'No', 'Occasional'],
      'key': 'skin_conditions'
    },
    {
      'question': 'How would you describe your natural look preference?',
      'options': [
        'Minimal makeup',
        'Natural enhanced',
        'Moderate makeup',
        'Bold makeup',
        'Dramatic makeup',
        'Experimental'
      ],
      'key': 'makeup_preference'
    },
  ];

  void _selectAnswer(String answer) {
    setState(() {
      _answers[_questions[_currentQuestion]['key']] = answer;
      if (_currentQuestion < _questions.length - 1) {
        _currentQuestion++;
      } else {
        _showResults = true;
      }
    });
  }

  void _goToPrevious() {
    if (_currentQuestion > 0) {
      setState(() {
        _currentQuestion--;
        _answers.remove(_questions[_currentQuestion]['key']);
      });
    }
  }

  void _reset() {
    setState(() {
      _currentQuestion = 0;
      _answers.clear();
      _showResults = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showResults) {
      return FaceTypeResultsScreen(answers: _answers, onReset: _reset);
    }

    final currentQ = _questions[_currentQuestion];
    final progressPercentage = ((_currentQuestion + 1) / _questions.length * 100).toStringAsFixed(0);

    return Scaffold(
      backgroundColor: AppTheme.background,
      drawer: AppDrawerUtil.buildAppDrawer(context),
      appBar: AppDrawerUtil.buildAppBarWithMenu(context, 'Face Type Analyzer'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Bar
            Container(
              width: double.infinity,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (_currentQuestion + 1) / _questions.length,
                  backgroundColor: transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Question ${_currentQuestion + 1} of ${_questions.length} ($progressPercentage%)',
              style: TextStyle(
                color: AppTheme.textGrey,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 32),

            // Question
            Text(
              currentQ['question'],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),

            // Options
            ...((currentQ['options'] as List<String>).map((option) {
              final isSelected = _answers[currentQ['key']] == option;
              return GestureDetector(
                onTap: () => _selectAnswer(option),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.primaryLight : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppTheme.primary : Colors.grey[300]!,
                      width: isSelected ? 2 : 1,
                    ),
                    boxShadow: [
                      if (isSelected)
                        BoxShadow(
                          color: AppTheme.primary.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? AppTheme.primary : Colors.grey[400]!,
                            width: 2,
                          ),
                        ),
                        child: isSelected
                            ? Center(
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          option,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.normal,
                            color: AppTheme.textDark,
                          ),
                        ),
                      ),
                      if (isSelected)
                        Icon(Icons.check_circle, color: AppTheme.primary, size: 24),
                    ],
                  ),
                ),
              );
            })),
            const SizedBox(height: 32),

            // Navigation Buttons
            Row(
              children: [
                if (_currentQuestion > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _goToPrevious,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: AppTheme.primary, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_back, color: AppTheme.primary),
                          const SizedBox(width: 8),
                          Text(
                            'Previous',
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_currentQuestion > 0) const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _answers[currentQ['key']] != null
                        ? () => _selectAnswer(_answers[currentQ['key']]!)
                        : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: AppTheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _currentQuestion == _questions.length - 1
                              ? 'Get Results'
                              : 'Next',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: _currentIndex,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: AppTheme.textGrey,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 0) {
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          } else if (index == 1) {
            Navigator.pushNamedAndRemoveUntil(context, '/favorites', (route) => false);
          } else if (index == 2) {
            Navigator.pushNamedAndRemoveUntil(context, '/settings', (route) => false);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

const transparent = Color(0x00000000);
