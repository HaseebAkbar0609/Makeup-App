import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../data/occasion_data.dart';
import '../widgets/app_drawer_util.dart';
import '../providers/favorites_provider.dart';
import 'gemini_chatbot_screen.dart';
import 'occasion_product_screen.dart';
import 'makeup_look_gallery_screen.dart';

class SubOccasionScreen extends StatefulWidget {
  final String mainOccasion;
  final List<Map<String, dynamic>>? subOccasions;

  const SubOccasionScreen({
    super.key,
    required this.mainOccasion,
    this.subOccasions,
  });

  @override
  State<SubOccasionScreen> createState() => _SubOccasionScreenState();
}

class _SubOccasionScreenState extends State<SubOccasionScreen> {
  @override
  Widget build(BuildContext context) {
    // Use passed sub-occasions or get from data
    late List<dynamic> itemsToDisplay;
    
    if (widget.subOccasions != null && widget.subOccasions!.isNotEmpty) {
      itemsToDisplay = widget.subOccasions!;
    } else {
      itemsToDisplay = occasionSubOptions[widget.mainOccasion] ?? [];
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      drawer: AppDrawerUtil.buildAppDrawer(context),
      appBar: AppDrawerUtil.buildAppBarWithMenu(context, '${widget.mainOccasion} Options'),
      body: itemsToDisplay.isEmpty
          ? Center(
              child: Text(
                'No options available',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemCount: itemsToDisplay.length,
                itemBuilder: (context, index) {
                  final item = itemsToDisplay[index];
                  
                  // Handle both Map<String, dynamic> and SubOccasion objects
                  String name = '';
                  String emoji = '';
                  String itemId = '';
                  
                  if (item is Map<String, dynamic>) {
                    name = item['name'] ?? '';
                    emoji = item['emoji'] ?? '✨';
                    itemId = name.toLowerCase().replaceAll(' ', '-');
                  } else if (item is SubOccasion) {
                    name = item.name;
                    emoji = item.icon;
                    itemId = name.toLowerCase().replaceAll(' ', '-');
                  }
                  
                  return Consumer<FavoritesProvider>(
                    builder: (context, favoritesProvider, _) {
                      final isFavorite = favoritesProvider.isFavorite(itemId);
                      
                      return GestureDetector(
                        onTap: () {
                          if (item is SubOccasion) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => OccasionProductScreen(
                                  subOccasion: item,
                                ),
                              ),
                            );
                          } else if (item is Map<String, dynamic>) {
                            // Handle various occasions with makeup looks gallery
                            String subOccasionName =
                                item['name'] ?? 'Makeup Look';
                            
                            // Map occasion names to gallery keys
                            String occasionKey = subOccasionName
                                .toLowerCase()
                                .replaceAll(' / ', '-')
                                .replaceAll(' & ', '-')
                                .replaceAll(' ', '-')
                                .replaceAll('/office', '')
                                .replaceAll('/casual', '')
                                .replaceAll('/active', '')
                                .replaceAll('/brunch', '')
                                .split('-')
                                .where((s) => s.isNotEmpty)
                                .join('-');

                            // Define valid occasion keys
                            final validOccasions = [
                              'work',
                              'shopping',
                              'weekend',
                              'gym',
                              'casual-party',
                              'club-night',
                              'garden-party',
                              'cocktail-party',
                            ];

                            if (validOccasions.contains(occasionKey)) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => MakeupLookGalleryScreen(
                                    occasion: occasionKey,
                                    occasionName: subOccasionName,
                                  ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('$subOccasionName - Coming soon!'),
                                ),
                              );
                            }
                          }
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primary.withValues(alpha: 0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Text(
                                emoji,
                                style: const TextStyle(fontSize: 32),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    if (item is SubOccasion)
                                      Text(
                                        item.description,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.textGrey,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                  ],
                                ),
                              ),
                              // Heart Icon
                              GestureDetector(
                                onTap: () {
                                  favoritesProvider.toggleFavorite(itemId);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        isFavorite
                                            ? '$name removed from favorites'
                                            : '$name added to favorites',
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
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppTheme.primary,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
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
    );
  }
}
