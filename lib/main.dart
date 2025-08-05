
import 'dart:io';
import 'package:architrack/firebase_options.dart';
import 'package:architrack/services/local_notification_service.dart';
import 'package:architrack/services/push_notification_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:architrack/controller/auth_controller.dart';
import 'package:architrack/controller/build_typecontroller.dart';
import 'package:architrack/controller/controller_auth.dart';
import 'package:architrack/services/api_service.dart';
import 'package:architrack/view/HomePage.dart';
import 'package:architrack/view/auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

// التعامل مع الإشعار بالخلفية (terminated)
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  LocalNotificationService.showBasicNotification(message);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kDebugMode) {
    HttpOverrides.global = MyHttpOverrides();
  }

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // إشعارات FCM و Local Notification
  await Future.wait([
    PushNotificationsService.init(),
    LocalNotificationService.init(),
  ]);

  // Inject API service and controllers
  final apiService = ApiService();
  Get.put(apiService);
  Get.put(AuthController(apiService));
  Get.put(AuthController2(apiService));

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthView(),
    );
  }
}