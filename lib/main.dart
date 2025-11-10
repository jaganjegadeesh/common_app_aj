// ignore_for_file: depend_on_referenced_packages, deprecated_member_use

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:local_notifier/local_notifier.dart';
import 'package:window_manager/window_manager.dart';
import '/firebase_options.dart';
import '/app/app.dart';
import '/services/services.dart';
import '/utils/utils.dart';
import 'package:firebase_app_check/firebase_app_check.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ✅ Enable Firestore offline persistence
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
    cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  );

  // ✅ Initialize App Check (important!)
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.playIntegrity, // use SafetyNet if PlayIntegrity unavailable
    appleProvider: AppleProvider.deviceCheck,
  );
//   await FirebaseAppCheck.instance.activate(
//   androidProvider: AndroidProvider.debug,
//   appleProvider: AppleProvider.deviceCheck,
// );

  // ✅ Platform-specific setup
  if (!kIsWeb) {
    if (kIsMobile) {
      // NotificationService.instance.initialize();
    } else if (kIsWindows) {
      await localNotifier.setup(appName: 'Common App');
      FirestoreNotificationListener.listenForNotifications();
      await windowManager.ensureInitialized();
    }
  }
  final app = Firebase.app();
  debugPrint('✅ Firebase initialized: ${app.name}');
  debugPrint('Firebase App ID: ${app.options.appId}');
  debugPrint('Firebase Project ID: ${app.options.projectId}');

  // ✅ Run your app
  runApp(const App());
}