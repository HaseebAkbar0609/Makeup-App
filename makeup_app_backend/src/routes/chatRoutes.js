const express = require('express');
const { chat } = require('../controllers/chatController');

const router = express.Router();

// Public so the in-app assistant works pre-login. Rate limiting can be added later.
router.post('/', chat);

module.exports = router;
