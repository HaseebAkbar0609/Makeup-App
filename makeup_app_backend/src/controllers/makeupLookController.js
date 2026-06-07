const makeupLookService = require('../services/makeupLookService');

async function listLooks(req, res, next) {
  try {
    const limit = Math.min(parseInt(req.query.limit || '50', 10), 100);
    const looks = await makeupLookService.listLooks({
      occasion: req.query.occasion,
      limit,
    });
    res.json({ looks });
  } catch (err) {
    next(err);
  }
}

async function getLookById(req, res, next) {
  try {
    const look = await makeupLookService.getLookById(req.params.id);
    if (!look) {
      return res.status(404).json({ error: 'Makeup look not found' });
    }
    res.json({ look });
  } catch (err) {
    next(err);
  }
}

async function searchLooks(req, res, next) {
  try {
    const looks = await makeupLookService.searchLooks(req.query.q);
    res.json({ looks });
  } catch (err) {
    next(err);
  }
}

async function getPopularLooks(req, res, next) {
  try {
    const looks = await makeupLookService.getPopularLooks();
    res.json({ looks });
  } catch (err) {
    next(err);
  }
}

async function createLook(req, res, next) {
  try {
    const look = await makeupLookService.createLook(req.body);
    res.status(201).json({ look });
  } catch (err) {
    next(err);
  }
}

async function updateLook(req, res, next) {
  try {
    const look = await makeupLookService.updateLook(req.params.id, req.body);
    if (!look) {
      return res.status(404).json({ error: 'Makeup look not found' });
    }
    res.json({ look });
  } catch (err) {
    next(err);
  }
}

async function deleteLook(req, res, next) {
  try {
    const deleted = await makeupLookService.deleteLook(req.params.id);
    if (!deleted) {
      return res.status(404).json({ error: 'Makeup look not found' });
    }
    res.json({ message: 'Makeup look deleted' });
  } catch (err) {
    next(err);
  }
}

module.exports = {
  listLooks,
  getLookById,
  searchLooks,
  getPopularLooks,
  createLook,
  updateLook,
  deleteLook,
};
