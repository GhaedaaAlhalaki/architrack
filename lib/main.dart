import 'dart:io';
import 'package:architrack/model/subtype_model.dart';
import 'package:architrack/view/projectstatus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:architrack/view/auth.dart';
import 'package:architrack/view/building_type.dart';
import 'package:architrack/view/subtype.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

void main() {
  // هذا الشرط يضمن تطبيق التعديل فقط في debug mode
  if (kDebugMode) {
    HttpOverrides.global = MyHttpOverrides();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // home: BuildingTypeSelectionPage(),
     //home: AuthView(),
     home:  ProjectTimelinePage(),
    );
  }
}