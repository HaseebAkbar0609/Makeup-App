# Glam AI — Smart Makeup & Beauty App (Flutter)

Glam AI is a Flutter beauty/makeup app with Firebase auth + Firestore, multiple
AI chatbots, a live beauty‑products REST API, an AES‑256 encrypted health log,
local notifications, background services, runtime permissions, and AdMob ads.

This README is the single source of truth for the project. Performance/profiling
notes live in [`PROFILING.md`](PROFILING.md).

---

## 1. Tech stack

| Layer | Tech |
|-------|------|
| Frontend | Flutter (Dart), Provider state management |
| Auth & DB | Firebase Auth + Cloud Firestore |
| Backend (optional) | Node.js + Firebase Admin (`../makeup_app_backend`) |
| AI | Google Gemini, xAI Grok (chatbots), Face++ (beauty score) |
| Public REST API | Makeup API (`makeup-api.herokuapp.com`) |
| Security | `encrypt` (AES‑256) + `flutter_secure_storage` |
| Ads | `google_mobile_ads` (AdMob) |
| Notifications | `flutter_local_notifications` |
| Permissions | `permission_handler` |
| Logging | `logger` |

---

## 2. Project architecture (`lib/`)

Clean, layered separation:

```
lib/
├── config/        # AppConfig (keys/endpoints via --dart-define), ApiConfig
├── data/          # Static/local fallback data sets
├── models/        # Immutable data models (UserModel, BeautyProduct, ...)
├── providers/     # State + services exposed via Provider (Auth, Favorites)
├── screens/       # Presentation layer (one widget per screen)
├── services/      # Business logic / integrations:
│                  #   ad_service, beauty_product_service, encryption_service,
│                  #   notification_service, permission_service,
│                  #   background_tip_service, secure_health_store,
│                  #   isolate_tasks, makeup_looks_service, xai_api_service
├── theme/         # AppTheme + ThemeProvider (light/dark)
├── utils/         # app_logger, performance_monitor, navigation
├── widgets/       # Reusable widgets (banner_ad_widget, drawers, ...)
├── firebase_options.dart
└── main.dart      # Composition root: init services + DI via MultiProvider
```

Dependency injection / wiring happens in `main.dart` (providers) and singletons
(`AuthService`, `AdService.instance`, etc.).

---

## 3. Grading rubric → where it lives

| # | Rubric item | Implementation |
|---|-------------|----------------|
| 1 | Complete App GUI | All screens themed (light/dark), consistent nav (drawer + bottom nav), loading/error/empty states (see `product_catalog_screen.dart`). |
| 2 | Firebase Auth & DB | `providers/auth_provider.dart` (register/login/logout, **password reset**, friendly errors, session persistence), Firestore per‑user profile + login history. |
| 3 | Encryption & Decryption | `services/encryption_service.dart` (**AES‑256‑CBC**, key in secure storage). Health log encrypted at rest via `services/secure_health_store.dart`; demo in `health_data_chart_screen.dart`. |
| 4 | Architecture & Code Org | Layered folders above; services/providers/models split; logging + config layers added. |
| 5 | External REST API (non‑Firebase) | `services/beauty_product_service.dart` + `screens/product_catalog_screen.dart` (Makeup API). Also Gemini/Grok/Face++ HTTP integrations. Keys moved to `config/app_config.dart`. |
| 6 | Profiling | `utils/performance_monitor.dart` (Timeline + timing). See `PROFILING.md`. |
| 7 | Logging & Debugging | `utils/app_logger.dart` (`logger`, levelled, debug vs release). All `print()` replaced. |
| 8 | Notifications & Events | `services/notification_service.dart` (instant, scheduled, daily recurring, tap→navigation). Wired in Settings. |
| 9 | Background, Services, Threading | `services/isolate_tasks.dart` via `compute()` (wellness score), `services/background_tip_service.dart` (periodic Timer service). |
| 10 | Permissions | `services/permission_service.dart` (`permission_handler`, rationale + open‑settings). Notifications/camera/photos. |
| 11 | Advertisement | `services/ad_service.dart` + `widgets/banner_ad_widget.dart` (TEST AdMob: banner in Beauty Shop, interstitial on “Compare Scores”). |
| 12 | Flutter Installation | This README (toolchain + build steps). |

---

## 4. Prerequisites & Flutter install (rubric item 12)

1. Install Flutter SDK: https://docs.flutter.dev/get-started/install
2. Verify the toolchain:
   ```bash
   flutter --version
   flutter doctor
   ```
   `flutter doctor` should show ✓ for Flutter, Android toolchain, and a device.
3. Android Studio + an emulator (or a physical device with USB debugging).

> **Windows + OneDrive note:** the project lives under a OneDrive path, so
> `flutter pub get` may print a symlink warning for
> `windows/flutter/ephemeral/.plugin_symlinks`. This is harmless for Android
> builds. To avoid it entirely, run **Android Studio / the terminal as
> Administrator**, or move the project outside OneDrive.

---

## 5. Setup & run

```bash
cd makeup_app
flutter pub get
flutter analyze        # static analysis
flutter run            # run on the selected device/emulator
```

### Running with secrets via --dart-define (recommended)

API keys are read from `--dart-define` (falling back to bundled dev keys):

```bash
flutter run \
  --dart-define=GEMINI_API_KEY=your_key \
  --dart-define=XAI_API_KEY=your_key \
  --dart-define=FACEPP_API_KEY=your_key \
  --dart-define=FACEPP_API_SECRET=your_secret \
  --dart-define=API_BASE_URL=http://10.0.2.2:3000
```

### Optional Node backend

```bash
cd makeup_app_backend
npm install
node src/index.js     # http://localhost:3000  (needs firebase-service-account.json)
```

---

## 6. Manual setup steps (must be done in consoles)

These require account/console access and cannot be automated in code:

1. **Firebase config (required for Auth/Firestore to actually work).**
   `lib/firebase_options.dart` and `android/app/google-services.json` currently
   contain `REPLACE_WITH_…` placeholders. In the Firebase Console for project
   `makeupapp-65bac`:
   - Add an Android app (package `com.example.makeup_app`), download the real
     `google-services.json` into `android/app/`.
   - Run `flutterfire configure` (or paste real values) to regenerate
     `firebase_options.dart`.
2. **Enable Firebase Auth** → Authentication → Sign‑in method → enable
   **Email/Password**. (Until then, login shows: “Email/Password sign‑in is not
   enabled…”.)
3. **Enable Cloud Firestore** → Firestore Database → Create database. (The
   backend log shows `Cloud Firestore API has not been used…` until enabled.)
4. **AdMob (item 11).** App currently uses Google **TEST** IDs (safe). To use
   real ads: create an AdMob account, then replace:
   - `AndroidManifest.xml` → `com.google.android.gms.ads.APPLICATION_ID`
   - `lib/config/app_config.dart` → `admobBannerAdUnitId`,
     `admobInterstitialAdUnitId`, `admobAppId`.
5. **Key rotation (security).** The dev Gemini/xAI/Face++ keys committed as
   fallbacks should be **rotated/revoked** and supplied via `--dart-define`.
6. **(Optional) FCM push.** This app uses *local* notifications (no server
   needed). For remote push, add `firebase_messaging`, register an FCM sender,
   and add a `google-services.json` with messaging enabled.

---

## 7. Demo script for the professor

| Feature | How to demo |
|---------|-------------|
| GUI / theming | Toggle **Dark Mode** in Settings; navigate via drawer + bottom nav. |
| Auth + DB | Register → login → edit profile (saved to Firestore) → **Forgot password?** |
| Encryption | Home → Daily Health Log → submit → **“Save Log (AES‑256 Encrypted)”** → dialog shows ciphertext + decrypted values. |
| REST API | Home → **Beauty Shop** → filter brand/type, search, pull‑to‑refresh, tap a product. |
| Profiling | Run `flutter run --profile`, open DevTools → Performance; see named slices (`BeautyApi.fetchProducts`, `app_startup_*`). See `PROFILING.md`. |
| Logging | Watch console: tagged logs `[Auth]`, `[BeautyApi]`, etc. |
| Notifications | Settings → **Send a test notification** / **Remind me in 10s** / enable **Daily Beauty Tips**; tap notification → opens Beauty Tips. |
| Background/Threading | Settings → **Live Beauty Tip** → Start/Stop (periodic service). Health Log → wellness score computed via `compute()` isolate. |
| Permissions | Settings → Permissions → Camera/Photos (rationale dialog). Beauty Score Showdown → pick image (photo permission). |
| Ads | Beauty Shop shows a **banner**; Beauty Score Showdown → **Compare Scores** shows an **interstitial**. |

---

## 8. Notes / known limitations

- Ads & notifications only render on Android/iOS (no‑op on web/desktop).
- Scheduled notifications use the device’s local zone set to UTC by default;
  one‑off “remind me in N seconds” and recurring daily intervals are accurate.
- The public Makeup API has no key; if offline, the catalog shows a small
  bundled fallback set.
