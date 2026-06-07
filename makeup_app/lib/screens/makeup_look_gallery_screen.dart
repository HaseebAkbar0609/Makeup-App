import 'package:flutter/material.dart';
import '../models/makeup_look_model.dart';
import '../data/makeup_looks_data.dart';
import '../services/makeup_looks_service.dart';
import '../theme/app_theme.dart';
import 'makeup_look_detail_screen.dart';

class MakeupLookGalleryScreen extends StatefulWidget {
  final String occasion;
  final String occasionName;

  const MakeupLookGalleryScreen({
    super.key,
    required this.occasion,
    required this.occasionName,
  });

  @override
  State<MakeupLookGalleryScreen> createState() =>
      _MakeupLookGalleryScreenState();
}

class _MakeupLookGalleryScreenState extends State<MakeupLookGalleryScreen> {
  late Future<List<MakeupLook>> _makeupLooksFuture;
  final MakeupLooksService _service = MakeupLooksService();

  @override
  void initState() {
    super.initState();
    _loadMakeupLooks();
  }

  void _loadMakeupLooks() {
    // First try backend API, fallback to local data
    _makeupLooksFuture = _service.getMakeupLooksByOccasion(widget.occasion).then<List<MakeupLook>>(
      (apiLooks) {
        if (apiLooks.isNotEmpty) {
          return apiLooks;
        } else {
          // Fallback to local data
          return makeupLooksByOccasion[widget.occasion] ?? [];
        }
      },
    ).catchError((_) {
      // On error, use local data
      return makeupLooksByOccasion[widget.occasion] ?? [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('${widget.occasionName} Makeup Looks',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<MakeupLook>>(
        future: _makeupLooksFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'No makeup looks available',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            );
          }

          final looks = snapshot.data!;

          return CustomScrollView(
            slivers: [
              // Header Info
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Choose Your Look',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap on any look to see products used and tutorial',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Gallery Grid
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final look = looks[index];
                      return _MakeupLookCard(
                        look: look,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MakeupLookDetailScreen(makeupLook: look),
                            ),
                          );
                        },
                      );
                    },
                    childCount: looks.length,
                  ),
                ),
              ),
              // Bottom spacing
              const SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MakeupLookCard extends StatelessWidget {
  final MakeupLook look;
  final VoidCallback onTap;

  const _MakeupLookCard({
    required this.look,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                look.lookImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),
            // Overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.7),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            // Info
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      look.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(look.difficulty),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            look.difficulty,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '⏱️ ${look.durationMinutes}m',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return Colors.green;
      case 'Medium':
        return Colors.orange;
      case 'Hard':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
