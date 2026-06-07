const express = require('express');
const {
  listLooks,
  getLookById,
  searchLooks,
  getPopularLooks,
  createLook,
  updateLook,
  deleteLook,
} = require('../controllers/makeupLookController');
const { authMiddleware } = require('../middleware/auth');

const router = express.Router();

router.get('/', listLooks);
router.get('/search', searchLooks);
router.get('/popular', getPopularLooks);
router.get('/:id', getLookById);
router.post('/', authMiddleware, createLook);
router.put('/:id', authMiddleware, updateLook);
router.delete('/:id', authMiddleware, deleteLook);

module.exports = router;
