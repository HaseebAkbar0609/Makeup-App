class ProductRecommendation {
  final String name;
  final String brand;
  final String description;
  final String category; // e.g., "Foundation", "Eyeshadow", "Lipstick"
  final String tip;

  ProductRecommendation({
    required this.name,
    required this.brand,
    required this.description,
    required this.category,
    required this.tip,
  });
}

class MakeupInspirationImage {
  final String imageUrl;
  final String description;

  MakeupInspirationImage({
    required this.imageUrl,
    required this.description,
  });
}

class MakeupInspiration {
  final String lookId;
  final String lookName;
  final String category;
  final String description;
  final List<MakeupInspirationImage> inspirationImages;
  final List<ProductRecommendation> productRecommendations;

  MakeupInspiration({
    required this.lookId,
    required this.lookName,
    required this.category,
    required this.description,
    required this.inspirationImages,
    required this.productRecommendations,
  });
}

// Comprehensive database of makeup inspirations with Google Images URLs
class MakeupInspirationDatabase {
  static final Map<String, MakeupInspiration> inspirations = {
    // ========== DAILY LOOKS ==========
    'natural-glow': MakeupInspiration(
      lookId: 'natural-glow',
      lookName: 'Natural Glow',
      category: 'Daily',
      description: 'Subtle, fresh-faced makeup for everyday wear with a healthy glow',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1632214002282-57b1a1d9fa9c?w=500&h=600&fit=crop',
          description: 'Natural glowing skin with minimal makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&h=600&fit=crop',
          description: 'Fresh and dewy natural makeup look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Radiant natural glow makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Glowing skin everyday makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1631746368173-b4318e3996d4?w=500&h=600&fit=crop',
          description: 'Natural facial glow',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Subtle everyday glow',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'CC Cream',
          brand: 'BB & CC Creams',
          description: 'Lightweight coverage that evens skin tone while letting natural skin shine through',
          category: 'Base',
          tip: 'Apply in dots and blend outward for natural finish',
        ),
        ProductRecommendation(
          name: 'Cream Blush',
          brand: 'Liquid & Cream',
          description: 'Buildable cream blush that gives natural flushed cheeks',
          category: 'Blush',
          tip: 'Use fingers to blend for a natural flush',
        ),
        ProductRecommendation(
          name: 'Highlighter Pen',
          brand: 'Face Highlighters',
          description: 'Subtle sparkle for cheekbones and brow bones',
          category: 'Highlighter',
          tip: 'Apply to high points of face for glow',
        ),
        ProductRecommendation(
          name: 'Natural Nude Lipstick',
          brand: 'Lipsticks',
          description: 'Nude tone that matches natural lip color',
          category: 'Lips',
          tip: 'Pair with gloss for glossy natural look',
        ),
      ],
    ),
    'office-look': MakeupInspiration(
      lookId: 'office-look',
      lookName: 'Office Look',
      category: 'Daily',
      description: 'Professional and polished makeup suitable for workplace',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Professional office makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Polished workplace makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Corporate look makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1632214002282-57b1a1d9fa9c?w=500&h=600&fit=crop',
          description: 'Business professional makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&h=600&fit=crop',
          description: 'Office appropriate makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1631746368173-b4318e3996d4?w=500&h=600&fit=crop',
          description: 'Sophisticated office look',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Full Coverage Foundation',
          brand: 'Foundations',
          description: 'Matte finish foundation for polished professional look',
          category: 'Base',
          tip: 'Use stippling motion for flawless coverage',
        ),
        ProductRecommendation(
          name: 'Brown Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Neutral browns for professional eye makeup',
          category: 'Eyes',
          tip: 'Apply matte brown to crease for definition',
        ),
        ProductRecommendation(
          name: 'Black Mascara',
          brand: 'Mascaras',
          description: 'Define and lengthen lashes professionally',
          category: 'Eyes',
          tip: 'Wiggle from root to tip for best coverage',
        ),
        ProductRecommendation(
          name: 'Nude Red Lipstick',
          brand: 'Lipsticks',
          description: 'Timeless nude red for professional appearance',
          category: 'Lips',
          tip: 'Use lip liner for precision and longevity',
        ),
      ],
    ),
    'casual-chic': MakeupInspiration(
      lookId: 'casual-chic',
      lookName: 'Casual Chic',
      category: 'Daily',
      description: 'Effortlessly stylish makeup with modern touch',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1550259090-9a8a4c9b8c9f?w=500&h=600&fit=crop',
          description: 'Chic casual makeup style',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Modern casual makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Stylish everyday look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1632214002282-57b1a1d9fa9c?w=500&h=600&fit=crop',
          description: 'Casual chic makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&h=600&fit=crop',
          description: 'Effortlessly stylish look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Contemporary casual makeup',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Tinted Moisturizer',
          brand: 'Base Products',
          description: 'Light coverage that feels like nothing but looks like everything',
          category: 'Base',
          tip: 'Perfect for casual looks',
        ),
        ProductRecommendation(
          name: 'Warm Toned Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Warm golds and coppers for casual appeal',
          category: 'Eyes',
          tip: 'Layer for depth',
        ),
        ProductRecommendation(
          name: 'Peach Blush',
          brand: 'Blushes',
          description: 'Warm peachy tone for youthful glow',
          category: 'Blush',
          tip: 'Blend upward to temples',
        ),
        ProductRecommendation(
          name: 'Peachy Nude Lipstick',
          brand: 'Lipsticks',
          description: 'Warm peachy tone matching eyeshadow',
          category: 'Lips',
          tip: 'Pair with gloss for casual effect',
        ),
      ],
    ),
    'minimal-makeup': MakeupInspiration(
      lookId: 'minimal-makeup',
      lookName: 'Minimal Makeup',
      category: 'Daily',
      description: 'Less is more with barely-there makeup aesthetic',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Minimalist makeup look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Barely-there makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Minimal coverage makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Minimalist aesthetic',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Less is more makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'No makeup makeup look',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Lip and Cheek Tint',
          brand: 'Multi-Use Products',
          description: 'One product for natural blush and lip color',
          category: 'Multi-use',
          tip: 'Use on lips and cheeks for cohesion',
        ),
        ProductRecommendation(
          name: 'Clear Brow Gel',
          brand: 'Brow Products',
          description: 'Groom brows without color',
          category: 'Brows',
          tip: 'Brush upward for natural effect',
        ),
        ProductRecommendation(
          name: 'Brown Mascara',
          brand: 'Mascaras',
          description: 'Softer than black for natural look',
          category: 'Eyes',
          tip: 'One coat is enough',
        ),
        ProductRecommendation(
          name: 'Moisturizing Lip Balm',
          brand: 'Lip Care',
          description: 'Keep lips hydrated and glossy',
          category: 'Lips',
          tip: 'Layer over tint for subtle shine',
        ),
      ],
    ),
    'sporty-look': MakeupInspiration(
      lookId: 'sporty-look',
      lookName: 'Sporty Look',
      category: 'Daily',
      description: 'Playful and energetic makeup for active lifestyle',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Athletic sporty makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Energetic sporty look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Playful active makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Fitness makeup look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Active lifestyle makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Vibrant sporty makeup',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Waterproof Foundation Stick',
          brand: 'Bases',
          description: 'Stays put through sweating and activity',
          category: 'Base',
          tip: 'Apply to high-impact areas first',
        ),
        ProductRecommendation(
          name: 'Bright Color Eyeliner',
          brand: 'Eyeliners',
          description: 'Fun pop of color for playful look',
          category: 'Eyes',
          tip: 'Apply to lower lash line',
        ),
        ProductRecommendation(
          name: 'Waterproof Mascara',
          brand: 'Mascaras',
          description: 'Won\'t smudge during workout',
          category: 'Eyes',
          tip: 'Pairs well with colorful liner',
        ),
        ProductRecommendation(
          name: 'Long-wear Lip Stain',
          brand: 'Lip Products',
          description: 'Stays through sweat and movement',
          category: 'Lips',
          tip: 'Bright color complements sporty vibe',
        ),
      ],
    ),
    'student-style': MakeupInspiration(
      lookId: 'student-style',
      lookName: 'Student Style',
      category: 'Daily',
      description: 'Fresh and fun makeup perfect for school or college',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Student makeup look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Fresh student style',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Fun college makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Youthful school look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Student aesthetic makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Fresh faced student',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Budget Foundation',
          brand: 'Affordable Bases',
          description: 'Great quality without breaking the bank',
          category: 'Base',
          tip: 'Perfect for daily use',
        ),
        ProductRecommendation(
          name: 'Fun Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Playful colors for experimenting',
          category: 'Eyes',
          tip: 'Mix colors for unique looks',
        ),
        ProductRecommendation(
          name: 'Colored Eyeliner',
          brand: 'Eyeliners',
          description: 'Express creativity with color',
          category: 'Eyes',
          tip: 'Try different colors daily',
        ),
        ProductRecommendation(
          name: 'Lip Gloss Palette',
          brand: 'Lip Products',
          description: 'Multiple shades for versatility',
          category: 'Lips',
          tip: 'Fun and youthful',
        ),
      ],
    ),

    // ========== PARTY LOOKS ==========
    'glamorous': MakeupInspiration(
      lookId: 'glamorous',
      lookName: 'Glamorous',
      category: 'Party',
      description: 'Elegant and sophisticated glamour for special occasions',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Glamorous party makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Elegant glamour look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Sophisticated glamour',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Red carpet glamor',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Luxurious glamorous look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'High glamor makeup',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Full Coverage Foundation',
          brand: 'Foundations',
          description: 'Luminous finish for camera-ready glow',
          category: 'Base',
          tip: 'Set with translucent powder',
        ),
        ProductRecommendation(
          name: 'Gold Shimmer Eyeshadow',
          brand: 'Eyeshadows',
          description: 'Luxurious gold for glamorous eyes',
          category: 'Eyes',
          tip: 'Pat onto lids for shine',
        ),
        ProductRecommendation(
          name: 'Volumizing Mascara',
          brand: 'Mascaras',
          description: 'Extra volume for dramatic lashes',
          category: 'Eyes',
          tip: 'Apply multiple coats',
        ),
        ProductRecommendation(
          name: 'Bold Red Lipstick',
          brand: 'Lipsticks',
          description: 'Classic glamorous red',
          category: 'Lips',
          tip: 'Use lip liner for precision',
        ),
      ],
    ),
    'smokey-eye': MakeupInspiration(
      lookId: 'smokey-eye',
      lookName: 'Smokey Eye',
      category: 'Party',
      description: 'Classic sultry smokey eye for drama and allure',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Smokey eye makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Sultry smokey eye',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Classic smokey look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Dramatic smokey eye',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Moody smokey makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Evening smokey eye',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Eyeshadow Primer',
          brand: 'Eye Primers',
          description: 'Keeps eyeshadow in place for hours',
          category: 'Eyes',
          tip: 'Essential for smokey look',
        ),
        ProductRecommendation(
          name: 'Black and Gray Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Perfect blend of blacks and grays for smokey effect',
          category: 'Eyes',
          tip: 'Blend shades for gradient effect',
        ),
        ProductRecommendation(
          name: 'Smudge Brush',
          brand: 'Brushes',
          description: 'Creates the perfect smokey diffusion',
          category: 'Tools',
          tip: 'Use windshield wiper motion',
        ),
        ProductRecommendation(
          name: 'Black Eyeliner Pencil',
          brand: 'Eyeliners',
          description: 'Define eyes for smokey appearance',
          category: 'Eyes',
          tip: 'Smudge along lash line',
        ),
      ],
    ),
    'bold-lips': MakeupInspiration(
      lookId: 'bold-lips',
      lookName: 'Bold Lips',
      category: 'Party',
      description: 'Statement-making bold lip color for confidence and style',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Bold lip makeup look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Statement bold lips',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Vibrant bold lip',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Confidence bold color',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Statement lip look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Party bold lips',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Bold Color Lipstick',
          brand: 'Lipsticks',
          description: 'Rich, saturated color that makes a statement',
          category: 'Lips',
          tip: 'Can be berry, purple, or classic red',
        ),
        ProductRecommendation(
          name: 'Lip Primer',
          brand: 'Lip Products',
          description: 'Keeps bold color from feathering',
          category: 'Lips',
          tip: 'Apply before lipstick',
        ),
        ProductRecommendation(
          name: 'Neutral Eye Palette',
          brand: 'Eyeshadows',
          description: 'Keep eyes neutral to let lips be the star',
          category: 'Eyes',
          tip: 'Use browns and nudes',
        ),
        ProductRecommendation(
          name: 'Lip Liner',
          brand: 'Lip Products',
          description: 'Define lips perfectly with matching liner',
          category: 'Lips',
          tip: 'Follow natural lip shape',
        ),
      ],
    ),
    'metallic-look': MakeupInspiration(
      lookId: 'metallic-look',
      lookName: 'Metallic Look',
      category: 'Party',
      description: 'Futuristic and shimmery metallic makeup for high-impact look',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Metallic party makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Shimmery metallic look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Futuristic metallic',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Chrome metallic makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Silver metallic look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Glamorous metallic sparkle',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Metallic Liquid Eyeshadow',
          brand: 'Liquid Products',
          description: 'Intense metallic shine and pigment',
          category: 'Eyes',
          tip: 'Apply with finger for maximum shine',
        ),
        ProductRecommendation(
          name: 'Chrome Highlighter',
          brand: 'Highlighters',
          description: 'Reflective chrome finish on high points',
          category: 'Face',
          tip: 'Apply to cheekbones and brow bones',
        ),
        ProductRecommendation(
          name: 'Metallic Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Selection of metallic shades in silver and gold',
          category: 'Eyes',
          tip: 'Mix and layer for custom shades',
        ),
        ProductRecommendation(
          name: 'Metallic Lip Paint',
          brand: 'Lip Products',
          description: 'Bold metallic lip color',
          category: 'Lips',
          tip: 'Coordinate with eye metallic',
        ),
      ],
    ),
    'gothic-style': MakeupInspiration(
      lookId: 'gothic-style',
      lookName: 'Gothic Style',
      category: 'Party',
      description: 'Dark, moody gothic makeup for edgy and mysterious vibe',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Gothic party makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Dark gothic look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Moody gothic style',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Edgy gothic makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Mysterious gothic vibe',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Dark gothic aesthetic',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Black Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Rich blacks and dark purples for gothic eyes',
          category: 'Eyes',
          tip: 'Layer for depth',
        ),
        ProductRecommendation(
          name: 'Black Kohl Eyeliner',
          brand: 'Eyeliners',
          description: 'Heavy black lining for gothic definition',
          category: 'Eyes',
          tip: 'Apply thick and smudge',
        ),
        ProductRecommendation(
          name: 'Dark Lipstick',
          brand: 'Lipsticks',
          description: 'Deep burgundy or black-tinted lipstick',
          category: 'Lips',
          tip: 'Matches gothic aesthetic',
        ),
        ProductRecommendation(
          name: 'Setting Spray',
          brand: 'Setting Products',
          description: 'Keep gothic makeup in place all night',
          category: 'Setting',
          tip: 'Spray in mist motion',
        ),
      ],
    ),
    'neon-glow': MakeupInspiration(
      lookId: 'neon-glow',
      lookName: 'Neon Glow',
      category: 'Party',
      description: 'Bright neon colors for bold and vibrant party statement',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Neon glow makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Bright neon look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Vibrant neon party',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Electric neon makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Bold neon glow',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Fluorescent neon colors',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Neon Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Bright neon shades in pink, green, purple',
          category: 'Eyes',
          tip: 'Use wet brush for intensity',
        ),
        ProductRecommendation(
          name: 'Neon Eyeliner',
          brand: 'Eyeliners',
          description: 'Bright color play across eyes',
          category: 'Eyes',
          tip: 'Great for graphic looks',
        ),
        ProductRecommendation(
          name: 'Neon Lip Gloss',
          brand: 'Lip Products',
          description: 'Glowing neon lip color',
          category: 'Lips',
          tip: 'Matches eye neon shades',
        ),
        ProductRecommendation(
          name: 'Glow Highlighter',
          brand: 'Highlighters',
          description: 'Creates luminous glow effect',
          category: 'Face',
          tip: 'Apply to high points for glow',
        ),
      ],
    ),

    // ========== WEDDING LOOKS ==========
    'indian-bridal': MakeupInspiration(
      lookId: 'indian-bridal',
      lookName: 'Indian Bridal',
      category: 'Wedding',
      description: 'Traditional Indian bridal makeup with rich colors and intricate details',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Indian bridal makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Traditional Indian bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Ornate Indian bridal',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Elaborate Indian bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Richly decorated Indian makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Royal Indian bridal',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Gold Eyeshadow',
          brand: 'Eyeshadows',
          description: 'Rich gold for traditional Indian bridal look',
          category: 'Eyes',
          tip: 'Layer with bronze',
        ),
        ProductRecommendation(
          name: 'Deep Red Lipstick',
          brand: 'Lipsticks',
          description: 'Traditional deep red for Indian bride',
          category: 'Lips',
          tip: 'Pair with gold accents',
        ),
        ProductRecommendation(
          name: 'Kajal Eyeliner',
          brand: 'Eyeliners',
          description: 'Heavy kohl for traditional intensity',
          category: 'Eyes',
          tip: 'Apply to upper and lower lash lines',
        ),
        ProductRecommendation(
          name: 'Red Bindi',
          brand: 'Decorative',
          description: 'Traditional bindi for Indian bridal',
          category: 'Accessories',
          tip: 'Apply to center of forehead',
        ),
      ],
    ),
    'arabian-style': MakeupInspiration(
      lookId: 'arabian-style',
      lookName: 'Arabian Style',
      category: 'Wedding',
      description: 'Luxurious Arabian wedding makeup with bold eyes and elegance',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Arabian bridal makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Luxurious Arabian style',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Middle Eastern bridal',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Elegant Arabian bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Bold Arabian makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Glamorous Arabian bridal',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Black Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Deep blacks for dramatic Arabian eyes',
          category: 'Eyes',
          tip: 'Apply heavily to lids',
        ),
        ProductRecommendation(
          name: 'Black Kohl Liner',
          brand: 'Eyeliners',
          description: 'Heavy kohl for signature Arabian eye',
          category: 'Eyes',
          tip: 'Line entire eye including waterline',
        ),
        ProductRecommendation(
          name: 'Volumizing Mascara',
          brand: 'Mascaras',
          description: 'Maximum lashes for dramatic effect',
          category: 'Eyes',
          tip: 'Apply 3+ coats',
        ),
        ProductRecommendation(
          name: 'Burgundy Lipstick',
          brand: 'Lipsticks',
          description: 'Rich burgundy for Arabian bride',
          category: 'Lips',
          tip: 'Matte finish for elegance',
        ),
      ],
    ),
    'western-bride': MakeupInspiration(
      lookId: 'western-bride',
      lookName: 'Western Bride',
      category: 'Wedding',
      description: 'Classic Western bridal makeup with timeless elegance and romance',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Western bridal makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Classic Western bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Romantic Western bridal',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Elegant white bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Timeless Western makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Graceful bride makeup',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Foundation + Primer',
          brand: 'Base',
          description: 'Flawless base for long wedding day',
          category: 'Base',
          tip: 'Use primer for 12+ hour wear',
        ),
        ProductRecommendation(
          name: 'Neutral Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Soft nudes and pinks for romantic look',
          category: 'Eyes',
          tip: 'Focus on crease definition',
        ),
        ProductRecommendation(
          name: 'Pink Champagne Highlighter',
          brand: 'Highlighters',
          description: 'Soft glow for romantic bride',
          category: 'Face',
          tip: 'Apply to high points subtly',
        ),
        ProductRecommendation(
          name: 'Nude Pink Lipstick',
          brand: 'Lipsticks',
          description: 'Romantic nude pink for bride',
          category: 'Lips',
          tip: 'Pairs with white dress beautifully',
        ),
      ],
    ),
    'asian-bridal': MakeupInspiration(
      lookId: 'asian-bridal',
      lookName: 'Asian Bridal',
      category: 'Wedding',
      description: 'Elegant East Asian bridal makeup with soft colors and perfect base',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Asian bridal makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'East Asian bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Elegant Asian bridal',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Porcelain Asian bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Soft Asian makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Beautiful Asian bridal',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'BB Cream',
          brand: 'Base',
          description: 'Porcelain finish for perfect Asian bride look',
          category: 'Base',
          tip: 'Layer for perfect coverage',
        ),
        ProductRecommendation(
          name: 'Soft Brown Eyeshadow',
          brand: 'Eyeshadows',
          description: 'Subtle browns for refined bridal look',
          category: 'Eyes',
          tip: 'Blend softly',
        ),
        ProductRecommendation(
          name: 'Gold Liner',
          brand: 'Eyeliners',
          description: 'Subtle gold for flattering eye definition',
          category: 'Eyes',
          tip: 'Apply thin line',
        ),
        ProductRecommendation(
          name: 'Peachy Nude Lipstick',
          brand: 'Lipsticks',
          description: 'Soft peach for Asian bridal elegance',
          category: 'Lips',
          tip: 'Creates gentle romantic look',
        ),
      ],
    ),
    'korean-style': MakeupInspiration(
      lookId: 'korean-style',
      lookName: 'Korean Style',
      category: 'Wedding',
      description: 'Modern Korean bridal makeup with gradient lips and glass skin',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Korean bridal makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Modern Korean bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Glass skin Korean style',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Contemporary Korean bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Gradient lips Korean makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Dewy Korean bridal',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Glass Skin Tint',
          brand: 'Base',
          description: 'Dewy luminous finish for glass skin look',
          category: 'Base',
          tip: 'Apply with beauty sponge',
        ),
        ProductRecommendation(
          name: 'Peachy Eyeshadow',
          brand: 'Eyeshadows',
          description: 'Warm peachy tones for naturally pretty eyes',
          category: 'Eyes',
          tip: 'Use cream formula for dewy finish',
        ),
        ProductRecommendation(
          name: 'Gradient Lip Tint',
          brand: 'Lip Products',
          description: 'Korean-style gradient lips with ombre effect',
          category: 'Lips',
          tip: 'Dab in center, blend outward',
        ),
        ProductRecommendation(
          name: 'Cream Highlighter',
          brand: 'Highlighters',
          description: 'Creamy highlighter for wet glossy look',
          category: 'Face',
          tip: 'Apply to inner corner of eyes',
        ),
      ],
    ),
    'minimalist-bride': MakeupInspiration(
      lookId: 'minimalist-bride',
      lookName: 'Minimalist Bride',
      category: 'Wedding',
      description: 'Clean and simple bridal makeup celebrating natural beauty and skin',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Minimalist bridal makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Clean minimal bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Simple natural bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Bare minimal makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'No makeup makeup bride',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Natural minimalist bridal',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Skin Tint',
          brand: 'Base',
          description: 'Barely-there coverage showing natural skin',
          category: 'Base',
          tip: 'Focus on blending',
        ),
        ProductRecommendation(
          name: 'Brow Pen',
          brand: 'Brow Products',
          description: 'Define brows naturally',
          category: 'Brows',
          tip: 'Use feathering technique',
        ),
        ProductRecommendation(
          name: 'Brown Mascara',
          brand: 'Mascaras',
          description: 'Soften lashes gently',
          category: 'Eyes',
          tip: 'One coat is ideal',
        ),
        ProductRecommendation(
          name: 'Lip Tint',
          brand: 'Lip Products',
          description: 'Natural lip color enhancement',
          category: 'Lips',
          tip: 'Barely-there coverage',
        ),
      ],
    ),

    // ========== CASUAL LOOKS ==========
    'latin-american': MakeupInspiration(
      lookId: 'latin-american',
      lookName: 'Latin American',
      category: 'Casual',
      description: 'Vibrant and warm Latin American makeup with bold colors',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Latin American makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Vibrant Latin look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Warm Latin makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Bold Latin American style',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Colorful Latin makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Festive Latin look',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Warm Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Warm oranges and warm reds for Latin vibes',
          category: 'Eyes',
          tip: 'Build color gradually',
        ),
        ProductRecommendation(
          name: 'Orange-Red Eyeliner',
          brand: 'Eyeliners',
          description: 'Playful orange-red liner',
          category: 'Eyes',
          tip: 'Apply to lower lash line',
        ),
        ProductRecommendation(
          name: 'Warm Blush',
          brand: 'Blushes',
          description: 'Warm peachy orange blush',
          category: 'Blush',
          tip: 'Blend upward naturally',
        ),
        ProductRecommendation(
          name: 'Orange-Red Lipstick',
          brand: 'Lipsticks',
          description: 'Vibrant warm red',
          category: 'Lips',
          tip: 'Shows personality',
        ),
      ],
    ),
    'bohemian': MakeupInspiration(
      lookId: 'bohemian',
      lookName: 'Bohemian',
      category: 'Casual',
      description: 'Free-spirited bohemian makeup with earthy and artistic touches',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Bohemian makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Free-spirited boho',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Artistic bohemian',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Earthy boho look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Natural bohemian',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Hippie bohemian style',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Earthy Eyeshadow Palette',
          brand: 'Eyeshadows',
          description: 'Browns, rustreds for bohemian vibes',
          category: 'Eyes',
          tip: 'Blend softly for artistic look',
        ),
        ProductRecommendation(
          name: 'Bronze Liner',
          brand: 'Eyeliners',
          description: 'Warm bronze instead of harsh black',
          category: 'Eyes',
          tip: 'Create artistic lines',
        ),
        ProductRecommendation(
          name: 'Terracotta Blush',
          brand: 'Blushes',
          description: 'Warm earthy blush',
          category: 'Blush',
          tip: 'Very bohemian',
        ),
        ProductRecommendation(
          name: 'Terracotta Lipstick',
          brand: 'Lipsticks',
          description: 'Warm earthy lip color',
          category: 'Lips',
          tip: 'Complements boho aesthetic',
        ),
      ],
    ),
    'retro-90s': MakeupInspiration(
      lookId: 'retro-90s',
      lookName: 'Retro 90s',
      category: 'Casual',
      description: 'Nostalgic 90s makeup with bold lines and cool tones',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: '90s retro makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Nostalgic 90s look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Retro 90s style',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Cool retro makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Bold 90s makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Throwback 90s aesthetic',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Cool Tone Eyeshadow',
          brand: 'Eyeshadows',
          description: 'Purples and cool browns for 90s vibe',
          category: 'Eyes',
          tip: 'Apply thick with bold edges',
        ),
        ProductRecommendation(
          name: 'Black Liquid Eyeliner',
          brand: 'Eyeliners',
          description: 'Sharp black lines for 90s graphic',
          category: 'Eyes',
          tip: 'Create cat-eye or sharp line',
        ),
        ProductRecommendation(
          name: 'Berry Lipstick',
          brand: 'Lipsticks',
          description: 'Deep berry tone so 90s',
          category: 'Lips',
          tip: 'Matte finish works great',
        ),
        ProductRecommendation(
          name: 'Glitter Eyeliner',
          brand: 'Eyeliners',
          description: 'Fun 90s glitter accent',
          category: 'Eyes',
          tip: 'Add to lower lash line',
        ),
      ],
    ),
    'grunge-look': MakeupInspiration(
      lookId: 'grunge-look',
      lookName: 'Grunge Look',
      category: 'Casual',
      description: 'Edgy grunge makeup with smudged dark tones and moody vibe',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Grunge makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Edgy grunge look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Moody grunge',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Smudged grunge makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Rock grunge aesthetic',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Dark grunge look',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Charcoal Eyeshadow',
          brand: 'Eyeshadows',
          description: 'Dark charcoal for smudged grunge look',
          category: 'Eyes',
          tip: 'Smudge deliberately',
        ),
        ProductRecommendation(
          name: 'Black Smudge Liner',
          brand: 'Eyeliners',
          description: 'Smudged black for grunge vibe',
          category: 'Eyes',
          tip: 'Keep it messy and intentional',
        ),
        ProductRecommendation(
          name: 'Dark Matte Lipstick',
          brand: 'Lipsticks',
          description: 'Deep burgundy or black lipstick',
          category: 'Lips',
          tip: 'Matte and moody',
        ),
        ProductRecommendation(
          name: 'Smudge Brush',
          brand: 'Brushes',
          description: 'Create intentional smudging',
          category: 'Tools',
          tip: 'Essential for grunge look',
        ),
      ],
    ),
    'beach-vibes': MakeupInspiration(
      lookId: 'beach-vibes',
      lookName: 'Beach Vibes',
      category: 'Casual',
      description: 'Fresh and dewy beach makeup with ocean and sun-inspired tones',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Beach makeup vibes',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Fresh beach look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Ocean inspired makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Sunny beach aesthetic',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Dewy beach makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Sun-kissed beach look',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Blue Eyeshadow',
          brand: 'Eyeshadows',
          description: 'Ocean-inspired blues',
          category: 'Eyes',
          tip: 'Pair with gold',
        ),
        ProductRecommendation(
          name: 'Waterproof Mascara',
          brand: 'Mascaras',
          description: 'Stay put in water',
          category: 'Eyes',
          tip: 'Black or brown',
        ),
        ProductRecommendation(
          name: 'Coral Blush',
          brand: 'Blushes',
          description: 'Sun-kissed coral',
          category: 'Blush',
          tip: 'Warm and peachy',
        ),
        ProductRecommendation(
          name: 'Coral Lip Gloss',
          brand: 'Lip Products',
          description: 'Shiny coral lips',
          category: 'Lips',
          tip: 'Add glossy shine',
        ),
      ],
    ),
    'hippie-chic': MakeupInspiration(
      lookId: 'hippie-chic',
      lookName: 'Hippie Chic',
      category: 'Casual',
      description: 'Free-spirited hippie chic makeup with retro groovy vibes',
      inspirationImages: [
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Hippie chic makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Retro hippie look',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Groovy hippie aesthetic',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500&h=600&fit=crop',
          description: 'Peace love hippie makeup',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=600&fit=crop',
          description: 'Free-spirited hippie',
        ),
        MakeupInspirationImage(
          imageUrl: 'https://images.unsplash.com/photo-1494598629175-651b7c76f425?w=500&h=600&fit=crop',
          description: 'Flower crown hippie vibe',
        ),
      ],
      productRecommendations: [
        ProductRecommendation(
          name: 'Neutral Earth Tones',
          brand: 'Eyeshadows',
          description: 'Neutral earth eyeshadow palette',
          category: 'Eyes',
          tip: 'Keep it natural',
        ),
        ProductRecommendation(
          name: 'Brown Eyeliner',
          brand: 'Eyeliners',
          description: 'Soft brown instead of black',
          category: 'Eyes',
          tip: 'Friendly and warm',
        ),
        ProductRecommendation(
          name: 'Brown Mascara',
          brand: 'Mascaras',
          description: 'Soft brown for hippie vibe',
          category: 'Eyes',
          tip: 'Keep it natural',
        ),
        ProductRecommendation(
          name: 'Nude or Pink Lipstick',
          brand: 'Lipsticks',
          description: 'Soft natural lip color',
          category: 'Lips',
          tip: 'Peace and love vibes',
        ),
      ],
    ),
  };

  static MakeupInspiration? getInspirationByLookId(String lookId) {
    return inspirations[lookId];
  }

  static List<MakeupInspiration> getInspirationsByCategory(String category) {
    return inspirations.values
        .where((inspiration) => inspiration.category == category)
        .toList();
  }
}
