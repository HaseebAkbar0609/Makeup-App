const { initFirebase } = require('./firebase');

async function connectDB() {
  initFirebase();
}

module.exports = { connectDB };
