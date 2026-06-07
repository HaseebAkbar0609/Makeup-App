const { generateReply } = require('../services/aiService');

/// POST /api/chat  { message: string, history?: [{role, content}] }
/// -> { reply: string }
async function chat(req, res, next) {
  try {
    const { message, history } = req.body || {};
    const reply = await generateReply({
      message,
      history: Array.isArray(history) ? history.slice(-12) : [],
    });
    res.json({ reply });
  } catch (err) {
    next(err);
  }
}

module.exports = { chat };
