import 'dart:io';
import 'package:architrack/firebase_options.dart';
import 'package:architrack/services/local_notification_service.dart';
import 'package:architrack/services/push_notification_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:architrack/controller/auth_controller.dart';
import 'package:architrack/controller/build_typecontroller.dart';
import 'package:architrack/controller/controller_auth.dart';
import 'package:architrack/controller/settings_controller.dart';
import 'package:architrack/controller/controller_Pricedatelisbuild.dart';
import 'package:architrack/services/api_service.dart';
import 'package:architrack/view/HomePage.dart';
import 'package:architrack/view/auth.dart';
import 'package:architrack/view/translations.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

// التعامل مع الإشعار بالخلفية (terminated)
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  LocalNotificationService.showBasicNotification(message);
}

final SettingsController settingsController = Get.put(SettingsController());

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kDebugMode) {
    HttpOverrides.global = MyHttpOverrides();
  }

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await Future.wait([
    PushNotificationsService.init(),
    LocalNotificationService.init(),
  ]);

  // Inject API service and controllers
  final apiService = ApiService();
  Get.put(apiService);
  Get.put(AuthController(apiService));
  Get.put(AuthController2(apiService));
  // يمكنك إضافة Controllers إضافية هنا حسب الحاجة
  // Get.put(BuildTypeController());
  // Get.put(ControllerPricedatelisBuild());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: settingsController.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
          locale: settingsController.locale.value,
          translations: AppTranslations(),
          home: AuthView(),
        ));
  }
}