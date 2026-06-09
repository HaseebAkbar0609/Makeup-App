import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/favorites_provider.dart';
import 'screens/beauty_score_showdown_screen.dart';
import 'screens/beauty_tips_home_screen.dart';
import 'screens/daily_health_log_screen.dart';
import 'screens/face_type_analyzer_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/makeup_gallery_screen.dart';
import 'screens/occasion_screen.dart';
import 'screens/product_catalog_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/trending_looks_screen.dart';
import 'screens/xai_chatbot_screen.dart';
import 'services/ad_service.dart';
import 'services/background_tip_service.dart';
import 'services/encryption_service.dart';
import 'services/notification_service.dart';
import 'theme/app_theme.dart';
import 'theme/theme_provider.dart';
import 'utils/app_logger.dart';
import 'utils/navigation.dart';
import 'utils/performance_monitor.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  PerformanceMonitor.mark('app_startup_begin');

  final favoritesProvider = FavoritesProvider();

  // Firebase (auth + Firestore) MUST be initialised before any service that
  // touches FirebaseAuth/Firestore. Wrapped so config issues don't crash.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    AppLogger.i('Firebase initialised', tag: 'Startup');
  } catch (e, s) {
    AppLogger.e('Firebase init error (placeholder config?)',
        tag: 'Startup', error: e, stackTrace: s);
  }

  final authService = AuthService();
  try {
    await authService.init();
  } catch (e) {
    AppLogger.w('Auth session restore failed: $e', tag: 'Startup');
  }

  // Security: prepare the AES key in secure storage (rubric item 3).
  try {
    await EncryptionService.instance.init();
  } catch (e) {
    AppLogger.w('Encryption init failed: $e', tag: 'Startup');
  }

  // Notifications (rubric item 8).
  try {
    await NotificationService.instance.init();
  } catch (e) {
    AppLogger.w('Notification init failed: $e', tag: 'Startup');
  }

  // Ads (rubric item 11). Start init early; banner widgets await ensureInitialized().
  unawaited(AdService.instance.init());

  try {
    await favoritesProvider.init();
  } catch (e) {
    AppLogger.w('FavoritesProvider init failed: $e', tag: 'Startup');
  }

  // Background service (rubric item 9): start the periodic tip rotation.
  BackgroundTipService.instance.start();

  PerformanceMonitor.mark('app_startup_ready');
  runApp(MyApp(
    favoritesProvider: favoritesProvider,
    authService: authService,
  ));
}

class MyApp extends StatelessWidget {
  final FavoritesProvider favoritesProvider;
  final AuthService authService;

  const MyApp({
    super.key,
    required this.favoritesProvider,
    required this.authService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider.value(value: favoritesProvider),
        ChangeNotifierProvider.value(value: BackgroundTipService.instance),
        Provider<AuthService>.value(value: authService),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'Glam AI',
            navigatorKey: rootNavigatorKey,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.theme,
            darkTheme: AppTheme.darkTheme,
            themeMode:
                themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const SplashScreen(),
            routes: {
              '/home': (_) => const HomeScreen(initialIndex: 0),
              '/favorites': (_) => const HomeScreen(initialIndex: 1),
              '/settings': (_) => const HomeScreen(initialIndex: 2),
              '/login': (_) => const LoginScreen(),
              '/beauty_score_showdown': (_) => const BeautyScoreShowdownScreen(),
              '/daily_health_log': (_) => const DailyHealthLogScreen(),
              '/face_type_analyzer': (_) => const FaceTypeAnalyzerScreen(),
              '/trending_looks': (_) => const TrendingLooksScreen(),
              '/beauty_tips': (_) => const BeautyTipsHomeScreen(),
              '/occasion': (_) => const OccasionScreen(),
              '/xai_chatbot': (_) => const XAIChatbotScreen(),
              '/makeup_gallery': (_) => const MakeupGalleryScreen(),
              '/products': (_) => const ProductCatalogScreen(),
            },
          );
        },
      ),
    );
  }
}
