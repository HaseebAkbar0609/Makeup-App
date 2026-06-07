import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/beauty_tips_data.dart';
import '../widgets/app_drawer_util.dart';
import '../providers/favorites_provider.dart';

class BeautyTipsDetailScreen extends StatefulWidget {
  final BeautyTip tip;
  final BeautyCategory category;

  const BeautyTipsDetailScreen({
    super.key,
    required this.tip,
    required this.category,
  });

  @override
  State<BeautyTipsDetailScreen> createState() => _BeautyTipsDetailScreenState();
}

class _BeautyTipsDetailScreenState extends State<BeautyTipsDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final tipId = widget.tip.title.toLowerCase().replaceAll(' ', '-');
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      drawer: AppDrawerUtil.buildAppDrawer(context),
      body: Consumer<FavoritesProvider>(
        builder: (context, favoritesProvider, _) {
          final isFavorite = favoritesProvider.isFavorite(tipId);
          
          return CustomScrollView(
            slivers: [
              // ── SliverAppBar with gradient ──
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: widget.category.color1,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.white, size: 16),
                  ),
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () {
                        favoritesProvider.toggleFavorite(tipId);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isFavorite
                                  ? '${widget.tip.title} removed from favorites'
                                  : '${widget.tip.title} added to favorites',
                            ),
                            backgroundColor: widget.category.color1,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    widget.tip.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [widget.category.color1, widget.category.color2],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -25,
                          top: -25,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.07),
                            ),
                          ),
                        ),
                        Positioned(
                          left: -20,
                          bottom: 0,
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.05),
                            ),
                          ),
                        ),
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 20),
                              Text(
                                widget.tip.emoji,
                                style: const TextStyle(fontSize: 58),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Info chips row ──
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Row(
                    children: [
                      _InfoChip(
                        label: '${widget.tip.tips.length} Tips',
                        color: widget.category.color1,
                        icon: Icons.lightbulb_outline,
                      ),
                      const SizedBox(width: 8),
                      _InfoChip(
                        label: widget.category.name,
                        color: widget.category.color2,
                        icon: Icons.category_outlined,
                      ),
                      const SizedBox(width: 8),
                      _InfoChip(
                        label: 'Natural',
                        color: Colors.green.shade600,
                        icon: Icons.eco_outlined,
                      ),
                    ],
                  ),
                ),
              ),

              // ── Section title ──
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: Text(
                    'Home Remedies',
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1C0F1D),
                    ),
                  ),
                ),
              ),

              // ── Tips List: Tip 1/N, Tip 2/N ... ──
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _TipCard(
                    index: index,
                    total: widget.tip.tips.length,
                    content: widget.tip.tips[index],
                    accentColor: widget.category.color1,
                  ),
                  childCount: widget.tip.tips.length,
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 40)),
            ],
          );
        },
      ),
    );
  }
}

// ── Info Chip ──
class _InfoChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;

  const _InfoChip({
    required this.label,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Tip Card — "Tip 1/10" exactly like your screenshot ──
class _TipCard extends StatelessWidget {
  final int index;
  final int total;
  final String content;
  final Color accentColor;

  const _TipCard({
    required this.index,
    required this.total,
    required this.content,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // "Tip X/Y" — teal/green color exactly like screenshot
            Text(
              'Tip ${index + 1}/$total',
              style: TextStyle(
                color: accentColor,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            // Divider
            Divider(
              color: accentColor.withValues(alpha: 0.15),
              thickness: 1,
              height: 1,
            ),
            const SizedBox(height: 12),
            // Tip content text
            Text(
              content,
              style: const TextStyle(
                fontSize: 14.5,
                color: Color(0xFF2D2D2D),
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
