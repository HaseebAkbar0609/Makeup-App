const { getAuth } = require('../config/firebase');
const { getUserByUid } = require('../services/userService');

async function authMiddleware(req, res, next) {
  const header = req.headers.authorization;
  if (!header || !header.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'Authentication required' });
  }

  try {
    const idToken = header.slice(7);
    const decoded = await getAuth().verifyIdToken(idToken);
    const user = await getUserByUid(decoded.uid);
    if (!user) {
      return res.status(401).json({ error: 'User profile not found' });
    }
    req.user = user;
    req.authUid = decoded.uid;
    next();
  } catch {
    return res.status(401).json({ error: 'Invalid or expired token' });
  }
}

module.exports = { authMiddleware };
