const { getAuth } = require('../config/firebase');
const { firebaseWebApiKey } = require('../config/env');
const {
  createUserProfile,
  getUserByUid,
  recordLogin,
  formatUser,
} = require('../services/userService');

async function signInWithPassword(email, password) {
  if (!firebaseWebApiKey) {
    const err = new Error(
      'FIREBASE_WEB_API_KEY is not configured. Use Firebase client SDK or set the web API key in .env'
    );
    err.status = 501;
    throw err;
  }

  const response = await fetch(
    `https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=${firebaseWebApiKey}`,
    {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        email,
        password,
        returnSecureToken: true,
      }),
    }
  );

  const data = await response.json();
  if (!response.ok) {
    const message = data?.error?.message || 'Login failed';
    const err = new Error(
      message === 'INVALID_LOGIN_CREDENTIALS'
        ? 'Invalid email or password'
        : message
    );
    err.status = 401;
    throw err;
  }

  return data;
}

async function register(req, res, next) {
  try {
    const { email, password, name } = req.body;
    if (!email || !password) {
      return res.status(400).json({ error: 'Email and password are required' });
    }

    const normalizedEmail = email.toLowerCase().trim();
    let userRecord;
    try {
      userRecord = await getAuth().createUser({
        email: normalizedEmail,
        password,
        displayName: name || 'User',
      });
    } catch (err) {
      if (err.code === 'auth/email-already-exists') {
        return res.status(409).json({ error: 'Email already registered' });
      }
      throw err;
    }

    const profile = await createUserProfile(userRecord.uid, {
      email: normalizedEmail,
      name: name || 'User',
    });

    const customToken = await getAuth().createCustomToken(userRecord.uid);
    res.status(201).json({
      token: customToken,
      note: 'Exchange custom token for ID token via Firebase client SDK',
      user: profile,
    });
  } catch (err) {
    next(err);
  }
}

async function login(req, res, next) {
  try {
    const { email, password, idToken } = req.body;

    if (idToken) {
      const decoded = await getAuth().verifyIdToken(idToken);
      let user = await getUserByUid(decoded.uid);
      if (!user) {
        user = await createUserProfile(decoded.uid, {
          email: decoded.email || '',
          name: decoded.name || 'User',
        });
      }
      await recordLogin(decoded.uid, { method: 'idToken' });
      return res.json({ token: idToken, user });
    }

    if (!email || !password) {
      return res.status(400).json({ error: 'Email and password are required' });
    }

    const authResult = await signInWithPassword(email, password);
    const uid = authResult.localId;
    let user = await getUserByUid(uid);
    if (!user) {
      user = await createUserProfile(uid, {
        email: authResult.email || email.toLowerCase().trim(),
        name: authResult.displayName || 'User',
      });
    }
    await recordLogin(uid, { method: 'password' });
    res.json({ token: authResult.idToken, user });
  } catch (err) {
    next(err);
  }
}

async function logout(req, res) {
  res.json({ message: 'Logged out successfully' });
}

module.exports = { register, login, logout, formatUser };
