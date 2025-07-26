// import 'package:get/get.dart';
// import 'package:untitled17/screen/external_details.dart';
// import 'package:untitled17/screen/internal_details.dart';

// enum BuildingType { residential, nonResidential }

// class SummaryController extends GetxController {
//   RxMap<String, String> internalSpecs = <String, String>{}.obs;
//   RxMap<String, String> externalSpecs = <String, String>{}.obs;
//   RxDouble totalPrice = 0.0.obs;

//   BuildingType buildingType = BuildingType.residential;

//   void updateInternalSpecs(Map<String, String> specs) {
//     internalSpecs.value = specs;
//     calculateTotalPrice();
//   }

//   void updateExternalSpecs(Map<String, String> specs) {
//     externalSpecs.value = specs;
//     calculateTotalPrice();
//   }

//   void calculateTotalPrice() {
//     double price = 0;
//     price += internalSpecs.length * 1000;
//     price += externalSpecs.length * 1500;

//     if (internalSpecs['نظام التكييف'] == "نعم") price += 2000;
//     if (internalSpecs['كاميرات مراقبة'] == "نعم") price += 1500;

//     totalPrice.value = price;
//   }

//   void goToEditInternal() {
//   //  Get.to(() => InternalSpecsPage(buildingType: buildingType));
//   }

//   void goToEditExternal() {
//   //  Get.to(() => ExternalSpecsPage(buildingType: buildingType));
//   }

//   void confirmPrice() {
//     Get.snackbar("تم", "تمت الموافقة على السعر");
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SmartSystem {
  final String name;
  final IconData icon;
  RxBool isEnabled = false.obs;

  SmartSystem({required this.name, required this.icon});
}

class SummaryController extends GetxController {
  var smartSystems = <SmartSystem>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSmartSystemsFromBackend();
  }

  void loadSmartSystemsFromBackend() {
    final dataFromBackend = [
      {"name": "نظام تكييف", "icon": "ac_unit"},
      {"name": "نظام إنارة", "icon": "lightbulb"},
      {"name": "نظام تدفئة", "icon": "whatshot"},
    ];

    smartSystems.value = dataFromBackend.map((item) {
      return SmartSystem(
        name: item['name']!,
        icon: _getIconData(item['icon']!),
      );
    }).toList();
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'ac_unit':
        return Icons.ac_unit;
      case 'lightbulb':
        return Icons.lightbulb;
      case 'whatshot':
        return Icons.whatshot;
      default:
        return Icons.device_unknown;
    }
  }

  void updateInternalSpecs(Map<String, String> specs) {
    // قم بحفظ المواصفات أو إرسالها للسيرفر
    print("Internal specs updated:");
    specs.forEach((k, v) => print("$k: $v"));
  }
}
