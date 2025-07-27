// import 'package:get/get.dart';
// import 'package:untitled17/controller/controller_Pricedatelisbuild.dart';

// class InternalSpecsController extends GetxController {
//   final RxMap<String, RxString> basicSpecs = <String, RxString>{}.obs;
//   final RxMap<String, RxString> finishingSpecs = <String, RxString>{}.obs;
//   final RxMap<String, RxBool> smartSystems = <String, RxBool>{}.obs;

//   final Rx<BuildingType?> buildingType = Rx<BuildingType?>(null);

//   void setBuildingType(BuildingType type) {
//     buildingType.value = type;
//     _initializeSpecs();
//   }

//   void _initializeSpecs() {
//     // مثال مواصفات أساسية
//     final basic = ["عدد غرف النوم", "عدد دورات المياه", "عدد الصالات", "عدد المطابخ"];
//     for (var item in basic) {
//       if (!basicSpecs.containsKey(item)) {
//         basicSpecs[item] = ''.obs;
//       }
//     }

//     // مثال تشطيبات
//     final finishing = ["نوع الأرضيات", "نوع الجدران", "نوع الأسقف"];
//     for (var item in finishing) {
//       if (!finishingSpecs.containsKey(item)) {
//         finishingSpecs[item] = 'رخام'.obs;
//       }
//     }

//     // مثال أنظمة ذكية
//     final smart = ["نظام التكييف", "كاميرات مراقبة", "نظام إنارة", "نظام تدفئة"];
//     for (var item in smart) {
//       if (!smartSystems.containsKey(item)) {
//         smartSystems[item] = false.obs;
//       }
//     }
//   }

//   void updateBasicSpec(String key, String value) {
//     if (basicSpecs.containsKey(key)) {
//       basicSpecs[key]!.value = value;
//     }
//   }

//   void updateFinishingSpec(String key, String value) {
//     if (finishingSpecs.containsKey(key)) {
//       finishingSpecs[key]!.value = value;
//     }
//   }

//   void updateSmartSystem(String key, bool value) {
//     if (smartSystems.containsKey(key)) {
//       smartSystems[key]!.value = value;
//     }
//   }

//   Map<String, String> getAllSpecs() {
//     final Map<String, String> result = {};
//     basicSpecs.forEach((key, value) {
//       result[key] = value.value;
//     });
//     finishingSpecs.forEach((key, value) {
//       result[key] = value.value;
//     });
//     smartSystems.forEach((key, value) {
//       result[key] = value.value ? 'نعم' : 'لا';
//     });
//     return result;
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InternalSpecsController extends GetxController {
  // المواصفات الأساسية
  final bedrooms = TextEditingController();
  final bathrooms = TextEditingController();
  final halls = TextEditingController();
  final kitchens = TextEditingController();

  // خيارات التشطيبات (تأتي من الباكند)
  RxList<String> flooringOptions = <String>[].obs;
  RxList<String> wallOptions = <String>[].obs;
  RxList<String> ceilingOptions = <String>[].obs;

  var selectedFlooring = RxnString();
  var selectedWall = RxnString();
  var selectedCeiling = RxnString();

  // الأنظمة الذكية (مفاتيحها وأيقوناتها وقيمها من الباكند)
  RxMap<String, RxBool> smartSystems = <String, RxBool>{}.obs;
  RxMap<String, IconData> smartSystemIcons = <String, IconData>{}.obs;

  /// تهيئة البيانات عند تحميل الصفحة
  @override
  void onInit() {
    super.onInit();
    fetchOptionsFromBackend();
  }

  /// محاكاة جلب البيانات من الباكند (استبدلها بنظام API فعلي لاحقًا)
  void fetchOptionsFromBackend() {
    // خيارات التشطيب
    flooringOptions.value = ['رخام', 'سيراميك', 'باركيه'];
    wallOptions.value = ['دهان', 'ورق جدران', 'خشب'];
    ceilingOptions.value = ['جبس', 'معلق', 'عادي'];

    // أنظمة ذكية - بإمكانك جلبها من API حقيقي لاحقًا
    final fetchedSystems = ['نظام أمني', 'نظام إضاءة ذكي', 'التحكم بدرجة الحرارة'];
    final icons = [Icons.security, Icons.lightbulb, Icons.thermostat];

    for (int i = 0; i < fetchedSystems.length; i++) {
      smartSystems[fetchedSystems[i]] = false.obs;
      smartSystemIcons[fetchedSystems[i]] = icons[i];
    }
  }

  /// لتجهيز البيانات من أجل صفحة الملخص
  Map<String, String> collectInternalSpecs() {
    final specs = <String, String>{
      'عدد غرف النوم': bedrooms.text,
      'عدد دورات المياه': bathrooms.text,
      'عدد الصالات': halls.text,
      'عدد المطابخ': kitchens.text,
      'نوع الأرضيات': selectedFlooring.value ?? '',
      'نوع الجدران': selectedWall.value ?? '',
      'نوع الأسقف': selectedCeiling.value ?? '',
    };

    smartSystems.forEach((key, value) {
      specs[key] = value.value ? 'نعم' : 'لا';
    });

    return specs;
  }

  @override
  void onClose() {
    bedrooms.dispose();
    bathrooms.dispose();
    halls.dispose();
    kitchens.dispose();
    super.onClose();
  }
}
