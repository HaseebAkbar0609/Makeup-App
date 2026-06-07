# Glam AI (Makeup App)

Monorepo for the **Glam AI** Flutter client and Node.js backend.

| Folder | Purpose |
|--------|---------|
| `makeup_app/` | Flutter frontend |
| `makeup_app_backend/` | Express API (deploy this on Render) |

## Deploy backend on Render

1. Connect this GitHub repo.
2. **Root Directory**: `makeup_app_backend`
3. Build: `npm install` · Start: `npm start`
4. Set environment variables from `makeup_app_backend/.env.example` (never commit `.env` or `firebase-service-account.json`).

See `makeup_app_backend/README.md` for API and local setup.
