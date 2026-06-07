import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:makeup_app/models/makeup_inspiration.dart';
import '../widgets/app_drawer_util.dart';
import 'product_recommendation_screen.dart';

class MakeupInspirationScreen extends StatefulWidget {
  final String lookId;
  final String lookName;
  final String category;

  const MakeupInspirationScreen({
    super.key,
    required this.lookId,
    required this.lookName,
    required this.category,
  });

  @override
  State<MakeupInspirationScreen> createState() =>
      _MakeupInspirationScreenState();
}

class _MakeupInspirationScreenState extends State<MakeupInspirationScreen>
    with TickerProviderStateMixin {
  MakeupInspiration? inspiration;
  List<AnimationController> _animationControllers = [];

  @override
  void initState() {
    super.initState();
    // Resolve by exact id, then by a kebab-cased lookName, then by category so
    // a mismatched id never crashes the screen (it previously force-unwrapped).
    inspiration = MakeupInspirationDatabase.getInspirationByLookId(widget.lookId) ??
        MakeupInspirationDatabase.getInspirationByLookId(
            widget.lookName.toLowerCase().trim().replaceAll(' ', '-')) ??
        _firstInCategory(widget.category);
    if (inspiration != null) {
      _initializeAnimations();
    }
  }

  MakeupInspiration? _firstInCategory(String category) {
    final matches =
        MakeupInspirationDatabase.getInspirationsByCategory(category);
    return matches.isNotEmpty ? matches.first : null;
  }

  void _initializeAnimations() {
    _animationControllers = List.generate(
      inspiration!.inspirationImages.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 300 + (index * 50)),
        vsync: this,
      )..forward(),
    );
  }

  @override
  void dispose() {
    for (var controller in _animationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _showProductRecommendations() {
    final insp = inspiration;
    if (insp == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ProductRecommendationScreen(
          inspiration: insp,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inspiration = this.inspiration;

    if (inspiration == null) {
      return Scaffold(
        drawer: AppDrawerUtil.buildAppDrawer(context),
        appBar: AppDrawerUtil.buildAppBarWithMenu(context, widget.lookName),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.brush_outlined, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  'Inspiration for "${widget.lookName}" is coming soon!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Check out our other looks in the meantime.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      drawer: AppDrawerUtil.buildAppDrawer(context),
      appBar: AppDrawerUtil.buildAppBarWithMenu(context, widget.lookName),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with category and title
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.pink.withValues(alpha: 0.1),
                          Colors.purple.withValues(alpha: 0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.pink.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                widget.category,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.pink,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                widget.lookName,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          inspiration.description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Get Inspired',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Tap on any image to see product recommendations',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                ],
              ),
            ),
          ),
          // Image Grid
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final image = inspiration.inspirationImages[index];
                  return ScaleTransition(
                    scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                      CurvedAnimation(
                        parent: _animationControllers[index],
                        curve: Curves.easeOut,
                      ),
                    ),
                    child: _InspirationImageCard(
                      image: image,
                      onTap: _showProductRecommendations,
                      isDark: isDark,
                    ),
                  );
                },
                childCount: inspiration.inspirationImages.length,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: ElevatedButton(
                  onPressed: _showProductRecommendations,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 14,
                    ),
                    backgroundColor: Colors.pink,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'View All Product Recommendations',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}

class _InspirationImageCard extends StatefulWidget {
  final MakeupInspirationImage image;
  final VoidCallback onTap;
  final bool isDark;

  const _InspirationImageCard({
    required this.image,
    required this.onTap,
    required this.isDark,
  });

  @override
  State<_InspirationImageCard> createState() => _InspirationImageCardState();
}

class _InspirationImageCardState extends State<_InspirationImageCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: _isHovered ? 0.3 : 0.1,
                ),
                blurRadius: _isHovered ? 12 : 6,
                offset: Offset(0, _isHovered ? 6 : 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                // Image
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: widget.isDark ? Colors.grey[800] : Colors.grey[200],
                  child: CachedNetworkImage(
                    imageUrl: widget.image.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    placeholder: (context, url) => Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey[400],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.image_not_supported,
                            color: Colors.grey,
                            size: 40,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Image not available',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Overlay with description
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(
                          alpha: _isHovered ? 0.7 : 0.4,
                        ),
                      ],
                    ),
                  ),
                ),
                // Description text
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.image.description,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (_isHovered) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Tap to see products',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.9),
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ],
                      ],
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
