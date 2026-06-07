import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer_util.dart';
import '../providers/favorites_provider.dart';
import 'gemini_chatbot_screen.dart';
import 'sub_occasion_screen.dart';

class OccasionScreen extends StatefulWidget {
  const OccasionScreen({super.key});

  @override
  State<OccasionScreen> createState() => _OccasionScreenState();
}

class _OccasionScreenState extends State<OccasionScreen> {
  int _currentIndex = 0;
  String? _selected;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, dynamic>> _occasions = [
    {
      'title': 'Daily / Casual',
      'icon': Icons.wb_sunny,
      'desc': 'For everyday looks',
      'subOccasions': [
        {'name': 'Work / Office', 'emoji': '💼'},
        {'name': 'Shopping / Casual', 'emoji': '🛍️'},
        {'name': 'Weekend Brunch', 'emoji': '☕'},
        {'name': 'Gym / Active', 'emoji': '💪'},
      ]
    },
    {
      'title': 'Party',
      'icon': Icons.celebration,
      'desc': 'For party nights',
      'subOccasions': [
        {'name': 'Casual Party', 'emoji': '🎉'},
        {'name': 'Club Night', 'emoji': '🌙'},
        {'name': 'Garden Party', 'emoji': '🌸'},
        {'name': 'Cocktail Party', 'emoji': '🍹'},
      ]
    },
    {
      'title': 'Wedding',
      'icon': Icons.diamond,
      'desc': 'For wedding events',
      'subOccasions': [
        {'name': 'Indian Wedding', 'emoji': '💃'},
        {'name': 'Italian Wedding', 'emoji': '🇮🇹'},
        {'name': 'Chinese Wedding', 'emoji': '🇨🇳'},
        {'name': 'Western Wedding', 'emoji': '💒'},
        {'name': 'Beach Wedding', 'emoji': '🏖️'},
        {'name': 'Royal Wedding', 'emoji': '👑'},
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppTheme.background,
      drawer: AppDrawerUtil.buildAppDrawer(context),
      appBar: AppDrawerUtil.buildAppBarWithMenu(
        context,
        'Choose Occasion',
        onMenuPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('What\'s the occasion?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('This helps us suggest the perfect look',
                style: TextStyle(color: AppTheme.textGrey)),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: _occasions.length,
                itemBuilder: (context, index) {
                  final occ = _occasions[index];
                  final occasionId = occ['title'].toLowerCase().replaceAll(' ', '-');
                  
                  return Consumer<FavoritesProvider>(
                    builder: (context, favoritesProvider, _) {
                      final isFavorite = favoritesProvider.isFavorite(occasionId);
                      
                      return GestureDetector(
                        onTap: () => setState(() => _selected = occ['title']),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _selected == occ['title']
                                ? AppTheme.primaryLight
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: _selected == occ['title']
                                    ? AppTheme.primary
                                    : Colors.transparent,
                                width: 2),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: AppTheme.primary,
                                child: Icon(occ['icon'], color: Colors.white),
                              ),
                              const SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(occ['title'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  Text(occ['desc'],
                                      style:
                                          TextStyle(color: AppTheme.textGrey)),
                                ],
                              ),
                              const Spacer(),
                              // Heart Icon
                              GestureDetector(
                                onTap: () {
                                  favoritesProvider.toggleFavorite(occasionId);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        isFavorite
                                            ? '${occ['title']} removed from favorites'
                                            : '${occ['title']} added to favorites',
                                      ),
                                      duration: const Duration(seconds: 1),
                                    ),
                                  );
                                },
                                child: Icon(
                                  isFavorite ? Icons.favorite : Icons.favorite_border,
                                  color: isFavorite ? Colors.red : Colors.grey,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              if (_selected == occ['title'])
                                Icon(Icons.check_circle, color: AppTheme.primary),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            if (_selected != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final selectedOcc = _occasions
                        .firstWhere((occ) => occ['title'] == _selected);
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => SubOccasionScreen(
                                mainOccasion: _selected!,
                                subOccasions:
                                    selectedOcc['subOccasions'])));
                  },
                  child: const Text('View Options →'),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const GeminiChatbotScreen(),
            ),
          );
        },
        icon: const Icon(Icons.chat_bubble),
        label: const Text('Chat with AI'),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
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