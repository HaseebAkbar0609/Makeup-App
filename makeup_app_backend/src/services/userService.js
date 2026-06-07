const { getFirestore } = require('../config/firebase');

const USERS_COLLECTION = 'users';

function formatUser(uid, data = {}) {
  return {
    uid,
    email: data.email || '',
    name: data.name || '',
    skinTone: data.skinTone || '',
    skinType: data.skinType || '',
    faceShape: data.faceShape || '',
    eyeColor: data.eyeColor || '',
    hairColor: data.hairColor || '',
    stylePreference: data.stylePreference || 'Modern',
    createdAt: data.createdAt?.toDate?.() || data.createdAt || null,
    updatedAt: data.updatedAt?.toDate?.() || data.updatedAt || null,
  };
}

async function getUserByUid(uid) {
  const doc = await getFirestore().collection(USERS_COLLECTION).doc(uid).get();
  if (!doc.exists) {
    return null;
  }
  return formatUser(uid, doc.data());
}

async function createUserProfile(uid, profile) {
  const now = new Date();
  const data = {
    email: profile.email || '',
    name: profile.name || 'User',
    skinTone: profile.skinTone || '',
    skinType: profile.skinType || '',
    faceShape: profile.faceShape || '',
    eyeColor: profile.eyeColor || '',
    hairColor: profile.hairColor || '',
    stylePreference: profile.stylePreference || 'Modern',
    createdAt: now,
    updatedAt: now,
  };

  await getFirestore().collection(USERS_COLLECTION).doc(uid).set(data);
  return formatUser(uid, data);
}

async function updateUserProfile(uid, updates) {
  const allowed = [
    'name',
    'skinTone',
    'skinType',
    'faceShape',
    'eyeColor',
    'hairColor',
    'stylePreference',
  ];
  const patch = { updatedAt: new Date() };
  for (const key of allowed) {
    if (updates[key] !== undefined) {
      patch[key] = updates[key];
    }
  }

  const ref = getFirestore().collection(USERS_COLLECTION).doc(uid);
  await ref.set(patch, { merge: true });
  const doc = await ref.get();
  return formatUser(uid, doc.data());
}

async function recordLogin(uid, meta = {}) {
  await getFirestore()
    .collection(USERS_COLLECTION)
    .doc(uid)
    .collection('loginHistory')
    .add({
      timestamp: new Date(),
      ...meta,
    });
}

module.exports = {
  getUserByUid,
  createUserProfile,
  updateUserProfile,
  recordLogin,
  formatUser,
};
