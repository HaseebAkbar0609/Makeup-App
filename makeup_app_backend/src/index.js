const express = require('express');
const cors = require('cors');
const { port, corsOrigin } = require('./config/env');
const { connectDB } = require('./config/db');
const { errorHandler } = require('./middleware/errorHandler');
const { seed } = require('./data/seedMakeupLooks');

const authRoutes = require('./routes/authRoutes');
const userRoutes = require('./routes/userRoutes');
const makeupLookRoutes = require('./routes/makeupLookRoutes');
const chatRoutes = require('./routes/chatRoutes');

async function start() {
  await connectDB();
  try {
    await seed();
  } catch (err) {
    console.warn('Seed skipped:', err.message);
  }

  const app = express();
  app.use(cors({ origin: corsOrigin }));
  app.use(express.json());

  app.get('/api/health', (req, res) => {
    res.json({ status: 'ok', service: 'makeup_app_backend', database: 'firestore' });
  });

  app.use('/api/auth', authRoutes);
  app.use('/api/users', userRoutes);
  app.use('/api/makeup-looks', makeupLookRoutes);
  app.use('/api/chat', chatRoutes);

  app.use(errorHandler);

  const server = app.listen(port, () => {
    console.log(`Makeup app backend running and listening on http://localhost:${port}`);
  });

  server.on('error', (err) => {
    if (err.code === 'EADDRINUSE') {
      console.error(
        `Port ${port} is already in use. Another backend instance may be running. ` +
          `Free the port (e.g. taskkill the PID from "netstat -ano | findstr :${port}") or set a different PORT in .env, then restart.`
      );
      process.exit(1);
    }
    throw err;
  });
}

start().catch((err) => {
  console.error('Failed to start server:', err);
  process.exit(1);
});
