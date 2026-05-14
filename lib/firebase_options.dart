// Firebase configuration sanitized for source control.
// API keys must be provided at build/run time with --dart-define.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static const String _webApiKey = String.fromEnvironment(
    'FIREBASE_WEB_API_KEY',
  );
  static const String _androidApiKey = String.fromEnvironment(
    'FIREBASE_ANDROID_API_KEY',
  );
  static const String _iosApiKey = String.fromEnvironment(
    'FIREBASE_IOS_API_KEY',
  );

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
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static FirebaseOptions get web => FirebaseOptions(
    apiKey: _requireValue(_webApiKey, 'FIREBASE_WEB_API_KEY'),
    appId: '1:948030505702:web:3791e978b2ab3973443127',
    messagingSenderId: '948030505702',
    projectId: 'testflutter-6a480',
    authDomain: 'testflutter-6a480.firebaseapp.com',
    storageBucket: 'testflutter-6a480.firebasestorage.app',
  );

  static FirebaseOptions get android => FirebaseOptions(
    apiKey: _requireValue(_androidApiKey, 'FIREBASE_ANDROID_API_KEY'),
    appId: '1:948030505702:android:84450ff53fe78588443127',
    messagingSenderId: '948030505702',
    projectId: 'testflutter-6a480',
    storageBucket: 'testflutter-6a480.firebasestorage.app',
  );

  static FirebaseOptions get ios => FirebaseOptions(
    apiKey: _requireValue(_iosApiKey, 'FIREBASE_IOS_API_KEY'),
    appId: '1:948030505702:ios:3dec2e85e552a0c1443127',
    messagingSenderId: '948030505702',
    projectId: 'testflutter-6a480',
    storageBucket: 'testflutter-6a480.firebasestorage.app',
    iosBundleId: 'com.example.myApp',
  );

  static FirebaseOptions get macos => FirebaseOptions(
    apiKey: _requireValue(_iosApiKey, 'FIREBASE_IOS_API_KEY'),
    appId: '1:948030505702:ios:3dec2e85e552a0c1443127',
    messagingSenderId: '948030505702',
    projectId: 'testflutter-6a480',
    storageBucket: 'testflutter-6a480.firebasestorage.app',
    iosBundleId: 'com.example.myApp',
  );

  static FirebaseOptions get windows => FirebaseOptions(
    apiKey: _requireValue(_webApiKey, 'FIREBASE_WEB_API_KEY'),
    appId: '1:948030505702:web:7f37f87101827f5f443127',
    messagingSenderId: '948030505702',
    projectId: 'testflutter-6a480',
    authDomain: 'testflutter-6a480.firebaseapp.com',
    storageBucket: 'testflutter-6a480.firebasestorage.app',
  );

  static String _requireValue(String value, String variableName) {
    if (value.isEmpty) {
      throw UnsupportedError(
        'Missing Firebase API key. Provide --dart-define=$variableName=... '
        'when running or building the app.',
      );
    }

    return value;
  }
}
