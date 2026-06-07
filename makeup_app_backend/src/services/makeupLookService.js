const { getFirestore } = require('../config/firebase');

const LOOKS_COLLECTION = 'makeup_looks';

function toResponse(data) {
  return {
    id: data.id,
    name: data.name,
    occasion: data.occasion,
    lookImageUrl: data.lookImageUrl || '',
    description: data.description || '',
    productsUsed: data.productsUsed || [],
    difficulty: data.difficulty || 'Medium',
    durationMinutes: data.durationMinutes ?? 15,
    tutorial: data.tutorial || '',
  };
}

async function listLooks({ occasion, limit = 50 } = {}) {
  let query = getFirestore().collection(LOOKS_COLLECTION);
  if (occasion) {
    query = query.where('occasion', '==', occasion.toLowerCase());
  }
  const snapshot = await query.limit(Math.min(limit, 100)).get();
  const looks = snapshot.docs.map((doc) => toResponse(doc.data()));
  looks.sort((a, b) => a.name.localeCompare(b.name));
  return looks;
}

async function getLookById(id) {
  const doc = await getFirestore().collection(LOOKS_COLLECTION).doc(id).get();
  if (!doc.exists) {
    return null;
  }
  return toResponse(doc.data());
}

async function searchLooks(queryText) {
  const q = (queryText || '').trim().toLowerCase();
  if (!q) {
    return [];
  }
  const snapshot = await getFirestore().collection(LOOKS_COLLECTION).get();
  return snapshot.docs
    .map((doc) => toResponse(doc.data()))
    .filter((look) => look.name.toLowerCase().includes(q))
    .slice(0, 20);
}

async function getPopularLooks() {
  const snapshot = await getFirestore().collection(LOOKS_COLLECTION).limit(10).get();
  const looks = snapshot.docs.map((doc) => toResponse(doc.data()));
  looks.sort((a, b) => a.difficulty.localeCompare(b.difficulty));
  return looks;
}

async function createLook(data) {
  const id = data.id;
  if (!id) {
    throw Object.assign(new Error('Look id is required'), { status: 400 });
  }
  const payload = {
    ...data,
    occasion: (data.occasion || '').toLowerCase(),
    productsUsed: data.productsUsed || [],
    createdAt: new Date(),
    updatedAt: new Date(),
  };
  await getFirestore().collection(LOOKS_COLLECTION).doc(id).set(payload);
  return toResponse(payload);
}

async function updateLook(id, data) {
  const ref = getFirestore().collection(LOOKS_COLLECTION).doc(id);
  const existing = await ref.get();
  if (!existing.exists) {
    return null;
  }
  const payload = {
    ...data,
    updatedAt: new Date(),
  };
  if (payload.occasion) {
    payload.occasion = payload.occasion.toLowerCase();
  }
  await ref.set(payload, { merge: true });
  const updated = await ref.get();
  return toResponse(updated.data());
}

async function deleteLook(id) {
  const ref = getFirestore().collection(LOOKS_COLLECTION).doc(id);
  const existing = await ref.get();
  if (!existing.exists) {
    return false;
  }
  await ref.delete();
  return true;
}

async function countLooks() {
  const snapshot = await getFirestore().collection(LOOKS_COLLECTION).limit(1).get();
  if (snapshot.empty) {
    return 0;
  }
  const all = await getFirestore().collection(LOOKS_COLLECTION).get();
  return all.size;
}

async function seedLooks(looks) {
  const batch = getFirestore().batch();
  for (const look of looks) {
    const ref = getFirestore().collection(LOOKS_COLLECTION).doc(look.id);
    batch.set(ref, {
      ...look,
      occasion: look.occasion.toLowerCase(),
      productsUsed: look.productsUsed || [],
      createdAt: new Date(),
      updatedAt: new Date(),
    });
  }
  await batch.commit();
}

module.exports = {
  listLooks,
  getLookById,
  searchLooks,
  getPopularLooks,
  createLook,
  updateLook,
  deleteLook,
  countLooks,
  seedLooks,
  toResponse,
};
