function errorHandler(err, req, res, next) {
  console.error(err);

  if (err.code === 'auth/email-already-exists') {
    return res.status(409).json({ error: 'Email already registered' });
  }
  if (err.code === 'auth/configuration-not-found') {
    return res.status(503).json({
      error: 'Firebase Authentication is not configured. Enable Email/Password in Firebase Console.',
    });
  }
  if (err.code === 7 || err.reason === 'SERVICE_DISABLED') {
    return res.status(503).json({
      error: 'Cloud Firestore API is disabled. Enable it in Google Cloud Console for this project.',
    });
  }

  const status = err.status || 500;
  res.status(status).json({
    error: err.message || 'Internal server error',
  });
}

module.exports = { errorHandler };
