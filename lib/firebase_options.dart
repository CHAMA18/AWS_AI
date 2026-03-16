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
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        throw UnsupportedError(
          'DefaultFirebaseOptions are only configured for web, Android, and iOS in this project.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBXwYELIqYDttQgwCtQN_j-bkkO3rYfi1M',
    appId: '1:502336559358:web:38ecfd6b3c265aa0362daf',
    messagingSenderId: '502336559358',
    projectId: 'fank-ca0e3',
    authDomain: 'fank-ca0e3.firebaseapp.com',
    storageBucket: 'fank-ca0e3.firebasestorage.app',
    measurementId: 'G-FJN5Z4K2L3',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD7XJkQk0PJPMia-SHovPzcqqK4QNOM5Pk',
    appId: '1:502336559358:android:641c0ad4591baa33362daf',
    messagingSenderId: '502336559358',
    projectId: 'fank-ca0e3',
    storageBucket: 'fank-ca0e3.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC1JD2UhJuKRDuIpL_SmZortpIETsdSINk',
    appId: '1:502336559358:ios:469b32ea0cb25a56362daf',
    messagingSenderId: '502336559358',
    projectId: 'fank-ca0e3',
    storageBucket: 'fank-ca0e3.firebasestorage.app',
    iosBundleId: 'com.presencekeeper.stackone',
  );
}
