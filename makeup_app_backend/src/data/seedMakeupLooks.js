require('dotenv').config();
const { initFirebase } = require('../config/firebase');
const { countLooks, seedLooks } = require('../services/makeupLookService');

const sampleLooks = [
  {
    id: 'work_1',
    name: 'Professional Neutral',
    occasion: 'work',
    lookImageUrl:
      'https://images.unsplash.com/photo-1607885591537-430345893a32?w=500&h=500&fit=crop',
    description: 'Clean, professional look perfect for office meetings',
    productsUsed: [
      {
        productName: 'Matte Foundation',
        brand: 'MAC',
        category: 'Face',
        color: 'NC42',
        productImageUrl:
          'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=300&h=300&fit=crop',
      },
    ],
    difficulty: 'Easy',
    durationMinutes: 15,
    tutorial: 'Apply foundation, bronze eyeshadow, brown liner, nude lipstick.',
  },
  {
    id: 'work_2',
    name: 'Bold Lip Professional',
    occasion: 'work',
    lookImageUrl:
      'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=500&h=500&fit=crop',
    description: 'Confident look with bold lip color for presentations',
    productsUsed: [],
    difficulty: 'Medium',
    durationMinutes: 20,
    tutorial: 'Minimal eye makeup with a statement lip.',
  },
  {
    id: 'shopping_1',
    name: 'Casual Day Out',
    occasion: 'shopping',
    lookImageUrl:
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500&h=500&fit=crop',
    description: 'Fresh and effortless for a day at the mall',
    productsUsed: [],
    difficulty: 'Easy',
    durationMinutes: 12,
    tutorial: 'Light base, peach blush, gloss.',
  },
  {
    id: 'club-night_1',
    name: 'Fierce Club',
    occasion: 'club-night',
    lookImageUrl:
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&h=500&fit=crop',
    description: 'Bold smokey eyes for nightlife',
    productsUsed: [],
    difficulty: 'Hard',
    durationMinutes: 35,
    tutorial: 'Deep smokey eye with glitter highlight.',
  },
];

async function seed() {
  initFirebase();
  const count = await countLooks();
  if (count === 0) {
    await seedLooks(sampleLooks);
    console.log(`Seeded ${sampleLooks.length} makeup looks to Firestore`);
  } else {
    console.log(`Skipped seeding; ${count} looks already exist in Firestore`);
  }
}

if (require.main === module) {
  seed().catch((err) => {
    console.error(err);
    process.exit(1);
  });
}

module.exports = { sampleLooks, seed };
