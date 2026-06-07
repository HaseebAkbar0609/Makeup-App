const express = require('express');
const { getMe, updateMe } = require('../controllers/userController');
const { authMiddleware } = require('../middleware/auth');

const router = express.Router();

router.use(authMiddleware);
router.get('/me', getMe);
router.put('/me', updateMe);

module.exports = router;
