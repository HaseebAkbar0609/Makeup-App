import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/favorites_provider.dart';
import 'tutorial_screen.dart';

class MakeupDetailScreen extends StatefulWidget {
  final String name;
  const MakeupDetailScreen({super.key, required this.name});

  @override
  State<MakeupDetailScreen> createState() => _MakeupDetailScreenState();
}

class _MakeupDetailScreenState extends State<MakeupDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final makeupId = widget.name.toLowerCase().replaceAll(' ', '-');
    
    return Consumer<FavoritesProvider>(
      builder: (context, favoritesProvider, _) {
        final isFavorite = favoritesProvider.isFavorite(makeupId);
        
        return Scaffold(
          backgroundColor: AppTheme.background,
          appBar: AppBar(
            title: Text(widget.name),
            backgroundColor: AppTheme.primary,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                onPressed: () {
                  favoritesProvider.toggleFavorite(makeupId);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(isFavorite
                        ? 'Removed from favorites'
                        : 'Added to favorites!'),
                    backgroundColor: AppTheme.primary,
                  ));
                },
              )
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 250,
                  color: AppTheme.primaryLight,
                  child: Icon(Icons.face_retouching_natural,
                      size: 100, color: AppTheme.primary),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.name,
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(
                            5,
                            (i) => Icon(Icons.star,
                                color: i < 4 ? Colors.amber : Colors.grey,
                                size: 20)),
                      ),
                      const SizedBox(height: 16),
                      const Text('Description',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        'This ${widget.name} look is perfect for creating a beautiful, '
                        'polished appearance. It enhances your natural features while '
                        'keeping you looking fresh and confident.',
                        style: TextStyle(color: AppTheme.textGrey, height: 1.5),
                      ),
                      const SizedBox(height: 24),
                      const Text('Products Needed',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      ...['Foundation', 'Concealer', 'Blush', 'Lipstick'].map((p) =>
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              backgroundColor: AppTheme.primaryLight,
                              child: Icon(Icons.brush, color: AppTheme.primary),
                            ),
                            title: Text(p),
                          )),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      TutorialScreen(lookName: widget.name))),
                          child: const Text('View Tutorial →'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
