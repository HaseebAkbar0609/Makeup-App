const admin = require('firebase-admin');
const { firebaseServiceAccountPath, firebaseProjectId } = require('./env');

let initialized = false;

function initFirebase() {
  if (initialized) {
    return admin;
  }

  const serviceAccount = require(firebaseServiceAccountPath);
  admin.initializeApp({
    credential: admin.credential.cert(serviceAccount),
    projectId: firebaseProjectId,
  });

  initialized = true;
  console.log(`Firebase Admin initialized for project: ${firebaseProjectId}`);
  return admin;
}

function getAuth() {
  return initFirebase().auth();
}

function getFirestore() {
  return initFirebase().firestore();
}

module.exports = { initFirebase, getAuth, getFirestore, admin: () => initFirebase() };
