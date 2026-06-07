const { geminiApiKey, geminiModels } = require('../config/env');

const SYSTEM_PROMPT =
  'You are Glam AI, a friendly professional beauty and makeup expert assistant. ' +
  'You help users with makeup techniques, skincare advice, product recommendations, ' +
  'and beauty trends. Keep responses concise (2-4 sentences) but informative and ' +
  'practical. Use a warm tone and the occasional tasteful emoji. Focus on ' +
  'beauty-related topics; politely redirect unrelated questions back to beauty.';

const GEMINI_HOST = 'https://generativelanguage.googleapis.com/v1beta/models';

/// Maps our neutral [{role, content}] message list to Gemini's `contents`.
function toGeminiContents(history, message) {
  const contents = [];
  for (const turn of history || []) {
    if (!turn || !turn.content) continue;
    const role = turn.role === 'assistant' || turn.role === 'model' ? 'model' : 'user';
    contents.push({ role, parts: [{ text: String(turn.content) }] });
  }
  contents.push({ role: 'user', parts: [{ text: String(message) }] });
  return contents;
}

async function callModel(model, history, message) {
  const url = `${GEMINI_HOST}/${model}:generateContent?key=${geminiApiKey}`;
  const body = {
    systemInstruction: { parts: [{ text: SYSTEM_PROMPT }] },
    contents: toGeminiContents(history, message),
    generationConfig: { temperature: 0.7, maxOutputTokens: 1024 },
  };

  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 30000);
  let res;
  try {
    res = await fetch(url, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(body),
      signal: controller.signal,
    });
  } finally {
    clearTimeout(timer);
  }

  const data = await res.json().catch(() => ({}));
  if (!res.ok) {
    const err = new Error(data?.error?.message || `Gemini HTTP ${res.status}`);
    err.status = res.status;
    err.transient = res.status === 429 || res.status === 503 || res.status >= 500;
    throw err;
  }

  const text = data?.candidates?.[0]?.content?.parts
    ?.map((p) => p.text || '')
    .join('')
    .trim();
  if (!text) {
    const blocked = data?.promptFeedback?.blockReason;
    const err = new Error(blocked ? `Response blocked: ${blocked}` : 'Empty AI response');
    err.status = 502;
    throw err;
  }
  return text;
}

/// Generates a chat reply, trying each configured model in order and retrying
/// transient (429/503/5xx) failures on the next model.
async function generateReply({ message, history }) {
  if (!geminiApiKey) {
    const err = new Error(
      'GEMINI_API_KEY is not configured on the server. Set it in makeup_app_backend/.env'
    );
    err.status = 501;
    throw err;
  }
  if (!message || !String(message).trim()) {
    const err = new Error('message is required');
    err.status = 400;
    throw err;
  }

  let lastErr;
  for (const model of geminiModels) {
    try {
      return await callModel(model, history, message);
    } catch (e) {
      lastErr = e;
      // Non-transient errors (e.g. 400/401) won't be fixed by another model.
      if (e.status && !e.transient && e.status !== 404 && e.status !== 400) {
        throw e;
      }
    }
  }
  throw lastErr || new Error('All AI models failed');
}

module.exports = { generateReply, SYSTEM_PROMPT };
