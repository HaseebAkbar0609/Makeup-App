// File generated for project makeupapp-65bac.
// Re-run `flutterfire configure` after adding an Android app in Firebase Console
// to refresh API keys and app IDs.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCq6iwg5s3sSasxLPSwKvqRyL3AbvcsaJA',
    appId: '1:727999027409:web:18336f5dc54fccdec4cdf0',
    messagingSenderId: '727999027409',
    projectId: 'makeupapp-65bac',
    authDomain: 'makeupapp-65bac.firebaseapp.com',
    storageBucket: 'makeupapp-65bac.firebasestorage.app',
    measurementId: 'G-Q7H3GL1JS2',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCOSGGJIbwV-f135rj74pHc78zAy5WMIYY',
    appId: '1:727999027409:android:ab98c2e808cd7d5ac4cdf0',
    messagingSenderId: '727999027409',
    projectId: 'makeupapp-65bac',
    storageBucket: 'makeupapp-65bac.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD6BnUGS8jViKjg8_UTsOclrcmGj9VQydk',
    appId: '1:727999027409:ios:fce4679123171ab3c4cdf0',
    messagingSenderId: '727999027409',
    projectId: 'makeupapp-65bac',
    storageBucket: 'makeupapp-65bac.firebasestorage.app',
    iosBundleId: 'com.example.makeupApp',
  );
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyD6BnUGS8jViKjg8_UTsOclrcmGj9VQydk',
    appId: '1:727999027409:ios:fce4679123171ab3c4cdf0',
    messagingSenderId: '727999027409',
    projectId: 'makeupapp-65bac',
    storageBucket: 'makeupapp-65bac.firebasestorage.app',
    iosBundleId: 'com.example.makeupApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCq6iwg5s3sSasxLPSwKvqRyL3AbvcsaJA',
    appId: '1:727999027409:web:b94a0312e8fb46cec4cdf0',
    messagingSenderId: '727999027409',
    projectId: 'makeupapp-65bac',
    authDomain: 'makeupapp-65bac.firebaseapp.com',
    storageBucket: 'makeupapp-65bac.firebasestorage.app',
    measurementId: 'G-7ECPKW71N3',
  );
}
