import 'dart:io';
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
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

void main() {
  if (kDebugMode) {
    HttpOverrides.global = MyHttpOverrides();
  }

  final apiService = ApiService();                 // ✅ إنشاء خدمة API
  Get.put(apiService);                             // ✅ تسجيلها في GetX
  Get.put(AuthController(apiService));
  Get.put(AuthController2(apiService));            // ✅ تمريرها إلى AuthController

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      //home: SplashView(),
      //home:HomePage(),
      home: AuthView(),

    );
  }
}
