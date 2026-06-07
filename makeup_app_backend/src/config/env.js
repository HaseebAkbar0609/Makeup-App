require('dotenv').config();
const path = require('path');

module.exports = {
  port: parseInt(process.env.PORT || '3000', 10),
  firebaseServiceAccountPath: path.resolve(
    process.env.FIREBASE_SERVICE_ACCOUNT_PATH || './firebase-service-account.json'
  ),
  firebaseProjectId: process.env.FIREBASE_PROJECT_ID || 'makeupapp-65bac',
  firebaseWebApiKey: process.env.FIREBASE_WEB_API_KEY || '',
  corsOrigin: process.env.CORS_ORIGIN || '*',
  // AI chatbot (Gemini). Key lives server-side so it is never shipped in the
  // Flutter client. Models are tried in order; the first that succeeds wins.
  geminiApiKey: process.env.GEMINI_API_KEY || '',
  geminiModels: (process.env.GEMINI_MODELS ||
    'gemini-2.5-flash,gemini-flash-latest,gemini-2.0-flash')
    .split(',')
    .map((m) => m.trim())
    .filter(Boolean),
};
