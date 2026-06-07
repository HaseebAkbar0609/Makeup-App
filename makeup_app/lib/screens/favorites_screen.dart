import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/favorites_provider.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritesProvider>(
      builder: (context, favoritesProvider, _) {
        final favoriteIds = favoritesProvider.getFavoriteLooksList();
        
        debugPrint('FavoritesScreen: favoriteIds count = ${favoriteIds.length}');
        debugPrint('FavoritesScreen: favoriteIds = $favoriteIds');

        // Display simple list of all favorited items
        final favoriteItems = favoriteIds.map((id) {
          // Convert ID to display name
          return id.replaceAll('-', ' ').replaceAll('_', ' ').toUpperCase();
        }).toList();

        return favoriteIds.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No Favorites Yet! ❤️',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.grey[600],
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Click the heart icon on any item to save it',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey[500],
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.explore),
                      label: const Text('Explore Items'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: favoriteItems.length,
                itemBuilder: (_, index) {
                  final itemName = favoriteItems[index];
                  final lookId = favoriteIds[index];
                  final isFavorite = favoritesProvider.isFavorite(lookId);

                  return _FavoriteLookCard(
                    itemName: itemName,
                    lookId: lookId,
                    isFavorite: isFavorite,
                    onFavoriteTap: () {
                      favoritesProvider.toggleFavorite(lookId);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isFavorite
                                ? '$itemName removed from favorites'
                                : '$itemName added to favorites',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                      // Trigger rebuild
                      setState(() {});
                    },
                  );
                },
              );
      },
    );
  }
}

class _FavoriteLookCard extends StatefulWidget {
  final String itemName;
  final String lookId;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const _FavoriteLookCard({
    required this.itemName,
    required this.lookId,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  State<_FavoriteLookCard> createState() => _FavoriteLookCardState();
}

class _FavoriteLookCardState extends State<_FavoriteLookCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _likeController;

  @override
  void initState() {
    super.initState();
    _likeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    if (widget.isFavorite) {
      _likeController.forward();
    }
  }

  @override
  void didUpdateWidget(_FavoriteLookCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFavorite != oldWidget.isFavorite) {
      if (widget.isFavorite) {
        _likeController.forward();
      } else {
        _likeController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _likeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.favorite,
                    color: AppTheme.primary,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                // Item name
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.itemName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Saved to favorites ❤️',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Remove button
                GestureDetector(
                  onTap: widget.onFavoriteTap,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 1.0, end: 1.2).animate(
                      CurvedAnimation(
                        parent: _likeController,
                        curve: Curves.elasticOut,
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}