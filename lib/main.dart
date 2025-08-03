import 'dart:io';
import 'package:architrack/controller/auth_controller.dart';
import 'package:architrack/controller/build_typecontroller.dart';
import 'package:architrack/controller/controller_auth.dart';
import 'package:architrack/controller/settings_controller.dart';
import 'package:architrack/services/api_service.dart';
import 'package:architrack/view/HomePage.dart';
import 'package:architrack/view/auth.dart';
import 'package:architrack/view/translations.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';//
import 'package:get/get.dart';

import 'controller/controller_Pricedatelisbuild.dart';


class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

void main() {
  if (kDebugMode) {
    HttpOverrides.global = MyHttpOverrides();
  }

  final apiService = ApiService();
  Get.put(apiService);
  Get.put(AuthController(apiService));
  Get.put(AuthController2(apiService));


  runApp(MyApp());
}
final SettingsController settingsController = Get.put(SettingsController());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Obx(() =>GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: settingsController.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
      locale: settingsController.locale.value,
      translations: AppTranslations(),
      home: AuthView(),

    ) );
  }
}
