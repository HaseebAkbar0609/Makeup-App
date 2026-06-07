# Makeup App Backend

Node.js/Express REST API for the **Glam AI** Flutter app (`makeup_app`).

## Prerequisites

- Node.js 18+
- MongoDB running locally (or a remote `MONGODB_URI`)

## Setup

```bash
cd makeup_app_backend
npm install
cp .env.example .env
# Edit .env if needed (PORT, MONGODB_URI, JWT_SECRET)
npm start
```

Server runs at `http://localhost:3000` by default.

## API Endpoints

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| GET | `/api/health` | No | Health check |
| POST | `/api/auth/register` | No | Register (`email`, `password`, `name`) |
| POST | `/api/auth/login` | No | Login â†’ returns JWT + user |
| POST | `/api/auth/logout` | Yes | Logout |
| GET | `/api/users/me` | Yes | Current user profile |
| PUT | `/api/users/me` | Yes | Update profile |
| GET | `/api/makeup-looks` | No | List looks (`?occasion=work`) |
| GET | `/api/makeup-looks/search` | No | Search (`?q=`) |
| GET | `/api/makeup-looks/popular` | No | Popular looks |
| GET | `/api/makeup-looks/:id` | No | Single look |
| POST | `/api/makeup-looks` | Yes | Create look |
| PUT | `/api/makeup-looks/:id` | Yes | Update look |
| DELETE | `/api/makeup-looks/:id` | Yes | Delete look |

Protected routes use header: `Authorization: Bearer <token>`

## Connect Flutter Frontend

1. Start this backend (`npm start`).
2. In `makeup_app`, the API base URL is configured in `lib/config/api_config.dart`.
3. **Android emulator**: default `http://10.0.2.2:3000` (maps to host localhost).
4. **Physical device**: use your PC's LAN IP, e.g. `http://192.168.1.10:3000`.
5. Override at build time:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000
```

## Run Both Projects

**Terminal 1 â€“ Backend:**
```bash
cd makeup_app_backend
npm install
npm start
```

**Terminal 2 â€“ Flutter:**
```bash
cd makeup_app
flutter pub get
flutter run
```
## Deploy on Render

1. Link this repository and set **Root Directory** to `makeup_app_backend`.
2. **Build command**: `npm install` · **Start command**: `npm start`.
3. Add env vars from `.env.example` in the Render dashboard (`MONGODB_URI`, `JWT_SECRET`, Firebase paths/keys, etc.). Upload or paste Firebase credentials via env/secrets — do not commit `.env` or `firebase-service-account.json`.

