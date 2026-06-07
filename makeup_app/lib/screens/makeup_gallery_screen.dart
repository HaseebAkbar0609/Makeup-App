import 'package:flutter/material.dart';
import '../models/makeup_look.dart';

class MakeupGalleryScreen extends StatefulWidget {
  const MakeupGalleryScreen({super.key});

  @override
  State<MakeupGalleryScreen> createState() => _MakeupGalleryScreenState();
}

class _MakeupGalleryScreenState extends State<MakeupGalleryScreen> {
  String selectedCategory = 'wedding';

  @override
  Widget build(BuildContext context) {
    Map<String, List<MakeupLook>> categoryLooks =
        getLooksByCategory(selectedCategory);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Makeup Looks Gallery'),
        elevation: 0,
        backgroundColor: Colors.pink.shade300,
      ),
      body: Column(
        children: [
          // Category Tabs
          Container(
            color: Colors.pink.shade100,
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryButton('Wedding', 'wedding'),
                  const SizedBox(width: 8),
                  _buildCategoryButton('Party', 'party'),
                  const SizedBox(width: 8),
                  _buildCategoryButton('Daily', 'daily'),
                ],
              ),
            ),
          ),
          // Subcategories and Looks
          Expanded(
            child: ListView(
              children: categoryLooks.entries.map((entry) {
                String subcategory = entry.key;
                List<MakeupLook> looks = entry.value;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Text(
                        subcategory,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.pink.shade600,
                            ),
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: looks.length,
                      itemBuilder: (context, index) {
                        return _buildMakeupLookCard(context, looks[index]);
                      },
                    ),
                    const SizedBox(height: 8),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryButton(String label, String category) {
    bool isSelected = selectedCategory == category;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          selectedCategory = category;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.pink.shade300 : Colors.white,
        foregroundColor: isSelected ? Colors.white : Colors.pink.shade300,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: Colors.pink.shade300,
            width: 2,
          ),
        ),
      ),
      child: Text(label),
    );
  }

  Widget _buildMakeupLookCard(BuildContext context, MakeupLook look) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MakeupLookDetailScreen(look: look),
          ),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image placeholder
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: look.primaryColor.withValues(alpha: 0.3),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Try to load actual image
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      child: Image.asset(
                        look.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Fallback if image not found
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  look.icon,
                                  size: 48,
                                  color: look.primaryColor,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Image coming soon',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: look.primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Look Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      look.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${look.timeInMinutes} mins',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                          ),
                        ),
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
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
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

class MakeupLookDetailScreen extends StatelessWidget {
  final MakeupLook look;

  const MakeupLookDetailScreen({super.key, required this.look});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(look.name),
        backgroundColor: look.primaryColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Container
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: look.primaryColor.withValues(alpha: 0.2),
              ),
              child: Image.asset(
                look.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          look.icon,
                          size: 120,
                          color: look.primaryColor,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Image coming soon',
                          style: TextStyle(
                            fontSize: 16,
                            color: look.primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Look Name
                  Text(
                    look.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: look.primaryColor,
                        ),
                  ),
                  const SizedBox(height: 8),
                  // Description
                  Text(
                    look.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 20),

                  // Quick Info Cards
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoCard(
                        'Time',
                        '${look.timeInMinutes} mins',
                        Icons.schedule,
                        Colors.blue,
                      ),
                      _buildInfoCard(
                        'Difficulty',
                        look.difficulty,
                        Icons.trending_up,
                        _getDifficultyColor(look.difficulty),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Products Used
                  Text(
                    'Products Used',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: look.primaryColor,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: look.productsUsed.map((product) {
                      return Chip(
                        label: Text(product),
                        backgroundColor: look.primaryColor.withValues(alpha: 0.2),
                        labelStyle: TextStyle(
                          color: look.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  // Try This Look Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: look.primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${look.name} added to favorites!'),
                            backgroundColor: look.primaryColor,
                          ),
                        );
                      },
                      child: const Text(
                        'Try This Look',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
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
