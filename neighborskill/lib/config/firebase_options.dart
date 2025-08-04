// Bu dosya Firebase CLI tarafından otomatik olarak oluşturulur
// Gerçek uygulamada `flutterfire configure` komutu ile oluşturmanız gerekir

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase yapılandırma seçeneklerinin varsayılan örneği
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      // Web platformu için yapılandırma
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'macOS platformu bu uygulama için desteklenmiyor.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'Windows platformu bu uygulama için desteklenmiyor.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'Linux platformu bu uygulama için desteklenmiyor.',
        );
      default:
        throw UnsupportedError(
          'Bilinmeyen platform için DefaultFirebaseOptions mevcut değil',
        );
    }
  }

  // Bu değerleri kendi Firebase projenizden almanız gerekir
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_API_KEY',
    appId: 'YOUR_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    authDomain: 'YOUR_AUTH_DOMAIN',
    storageBucket: 'YOUR_STORAGE_BUCKET',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_API_KEY',
    appId: 'YOUR_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_STORAGE_BUCKET',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_API_KEY',
    appId: 'YOUR_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_STORAGE_BUCKET',
    iosClientId: 'YOUR_IOS_CLIENT_ID',
    iosBundleId: 'com.example.neighborskill',
  );
}