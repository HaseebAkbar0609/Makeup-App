const { updateUserProfile } = require('../services/userService');

async function getMe(req, res) {
  res.json({ user: req.user });
}

async function updateMe(req, res, next) {
  try {
    const user = await updateUserProfile(req.authUid, req.body);
    res.json({ user });
  } catch (err) {
    next(err);
  }
}

module.exports = { getMe, updateMe };
