# Panduan Integrasi Firebase Crashlytics & Analytics (FlutterFire)

Dokumen ini menyimpan langkah nyata untuk menyambungkan proyek ke Firebase ketika akun & proyek Firebase live sudah disiapkan.

## 1. Tambah Dependensi & Konfigurasi

```bash
flutter pub add firebase_core firebase_crashlytics firebase_analytics
dart pub global activate flutterfire_cli
flutterfire configure
```

> Jangan meng-commit kredensial rahasia layanan server. Pastikan `google-services.json` hanya digunakan sesuai kebijakan proyek tim.

## 2. Pemasangan Error Handler (Sesuai Codelab #14)

```dart
import 'dart:ui';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  runApp(const MyApp());
}
```

## 3. Pencatatan Event Non-Sensitif

```dart
await FirebaseAnalytics.instance.logEvent(
  name: 'beta_feedback_sent',
  parameters: {'screen_name': 'home'},
);
```

## 4. Uji Crash Khusus Perangkat Uji

- Untuk memverifikasi Crashlytics secara nyata, panggil `FirebaseCrashlytics.instance.crash()` **hanya** pada tombol uji sementara di perangkat uji internal, lalu hapus tombol tersebut sebelum rilis publik.
- Pastikan plugin Gradle Crashlytics aktif di `android/app/build.gradle.kts` saat membangun `.aab` rilis.
