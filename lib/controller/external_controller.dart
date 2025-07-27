
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/api_service.dart';
import '../view/building_screen.dart';

class ItemData {
  final int id;
  final String label;
  final IconData icon;
  ItemData(this.id, this.label, this.icon);

  // لكي نتمكن من مقارنة العناصر في DropdownButton
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ItemData && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}


class SpecificationItem {
  final int id;
  final String nameAr;
  final String inputType; // "dropdown", "text", "checkbox"
  final double? price;
  final IconData itemIcon;
  final List<ItemData> options;

  RxBool isChecked;
  TextEditingController? textController;

  SpecificationItem({
    required this.id,
    required this.nameAr,
    required this.inputType,
    this.price,
    required this.itemIcon,
    this.options = const [],
    bool initialChecked = false,
  }) : isChecked = initialChecked.obs; // تهيئة RxBool

  TextEditingController getController() {
    if (textController == null) {
      textController = TextEditingController();
    }
    return textController!;
  }


  void disposeController() {
    textController?.dispose();
  }
}
class SpecificationCategory {
  final int id;
  final String nameAr;
  final String type; // مثل "exterior"
  final List<SpecificationItem> items;

  SpecificationCategory({
    required this.id,
    required this.nameAr,
    required this.type,
    required this.items,
  });
}


class ExternalSpecsController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  int? buildingTypeId;
  String? specType;

  RxList<SpecificationCategory> categories = <SpecificationCategory>[].obs;

  RxMap<int, Rx<ItemData?>> selectedDropdownValues = <int, Rx<ItemData?>>{}.obs;


  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      buildingTypeId = Get.arguments['buildingTypeId'];
      specType = Get.arguments['type'];
      print('Received buildingTypeId: $buildingTypeId, type: $specType');
    }
    fetchDataFromBackend();
  }



  Future<void> fetchDataFromBackend() async {
    isLoading.value = true;
    try {
      Map<String, dynamic> requestBody = {};
      if (buildingTypeId != null) {
        requestBody['building_type_id'] = buildingTypeId;
      }
      if (specType != null) {
        requestBody['type'] = specType;
      }

      final responseData = await _apiService.post(
        '/building-specifications',
        requestBody,
      );

      print('Full Backend Response: $responseData');

      if (responseData['success'] == true && responseData['data'] is List) {
        List<dynamic> data = responseData['data'];

        categories.clear();
        selectedDropdownValues.clear();

        for (var categoryJson in data) {
          List<SpecificationItem> currentCategoryItems = [];
          if (categoryJson['children'] is List) {
            for (var itemJson in categoryJson['children']) {
              int itemId = itemJson['id'] ?? 0;
              String nameAr = itemJson['name_ar'] ?? '';
              String inputType = itemJson['input_type'] ?? '';
              double? price = double.tryParse(itemJson['price']?.toString() ?? '');
              String? iconName = itemJson['icon'];
              IconData itemIcon = _getIconForString(iconName, nameAr);

              List<ItemData> itemOptions = [];
              if (inputType == 'dropdown' && itemJson['children'] is List && itemJson['children'].isNotEmpty) {
                for (var optionJson in itemJson['children']) {
                  itemOptions.add(ItemData(
                    optionJson['id'] ?? 0,
                    optionJson['name_ar'] ?? '',
                    _getIconForString(optionJson['icon']),
                  ));
                }
              } else if (inputType == 'dropdown') {
                print('Warning: Dropdown "$nameAr" has no options from backend. Will appear empty.');
              }

              SpecificationItem item = SpecificationItem(
                id: itemId,
                nameAr: nameAr,
                inputType: inputType,
                price: price,
                itemIcon: itemIcon,
                options: itemOptions,
              );

              currentCategoryItems.add(item);

              if (inputType == 'dropdown') {
                selectedDropdownValues[itemId] = Rx<ItemData?>(null);
              }
            }
          }
          categories.add(SpecificationCategory(
            id: categoryJson['id'] ?? 0,
            nameAr: categoryJson['name_ar'] ?? '',
            type: categoryJson['type'] ?? '',
            items: currentCategoryItems,
          ));
        }

      } else {
        print('Error: Invalid response format or success is false. Response: $responseData');
        Get.snackbar(
          'خطأ في البيانات',
          'هيكل البيانات المستلم من الخادم غير متوقع.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('Error fetching data from backend: $e');
      Get.snackbar(
        'خطأ في جلب البيانات',
        'فشل في جلب البيانات من الخادم. يرجى التأكد من اتصال الإنترنت وتسجيل الدخول.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  IconData _getIconForString(String? iconName, [String? nameArFallback]) {

    if (iconName != null && iconName.isNotEmpty) {
      switch (iconName) {
        case 'Icons.crop_square': return Icons.crop_square;
        case 'Icons.format_paint': return Icons.format_paint;
        case 'Icons.texture': return Icons.texture;
        case 'Icons.circle': return Icons.circle;
        case 'Icons.circle_outlined': return Icons.circle_outlined;
        case 'Icons.blur_on': return Icons.blur_on;
        case 'Icons.window': return Icons.window;
        case 'Icons.grid_view': return Icons.grid_view;
        case 'Icons.electrical_services': return Icons.electrical_services;
        case 'Icons.bolt': return Icons.bolt;
        case 'Icons.water': return Icons.water;
        case 'Icons.waves': return Icons.waves;
        case 'Icons.local_shipping': return Icons.local_shipping;
        case 'Icons.park': return Icons.park;
        case 'Icons.pool': return Icons.pool;
        case 'Icons.security': return Icons.security;
        case 'Icons.chair': return Icons.chair;
        case 'Icons.door_front_door': return Icons.door_front_door;
        case 'Icons.location_on': return Icons.location_on;
        case 'Icons.local_parking': return Icons.local_parking;
        case 'Icons.grass': return Icons.grass;
        case 'Icons.fence': return Icons.fence;
        case 'Icons.sewer_alert': return Icons.safety_check;
        case 'Icons.wifi': return Icons.wifi;
        case 'Icons.local_gas_station': return Icons.local_gas_station;
      // ... أضيفي أيقونات أخرى تعرفينها
      }
    }

    // إذا لم يكن iconName موجودًا أو لم يتطابق، حاول التخمين من nameArFallback
    if (nameArFallback != null && nameArFallback.isNotEmpty) {
      if (nameArFallback.contains('مداخل')) return Icons.door_front_door;
      if (nameArFallback.contains('موقع المدخل')) return Icons.location_on;
      if (nameArFallback.contains('مواقف')) return Icons.local_parking;
      if (nameArFallback.contains('حديقة')) return Icons.grass;
      if (nameArFallback.contains('مسبح')) return Icons.pool;
      if (nameArFallback.contains('مجلس')) return Icons.chair;
      if (nameArFallback.contains('سور')) return Icons.fence;
      if (nameArFallback.contains('حارس')) return Icons.security;
      if (nameArFallback.contains('كهرباء')) return Icons.electrical_services;
      if (nameArFallback.contains('ماء')) return Icons.water;
      if (nameArFallback.contains('صرف صحي')) return Icons.safety_check;
      if (nameArFallback.contains('إنترنت')) return Icons.wifi;
      if (nameArFallback.contains('غاز')) return Icons.local_gas_station;
      if (nameArFallback.contains('تشطيب')) return Icons.format_paint;
      if (nameArFallback.contains('واجهة')) return Icons.blur_on;
      if (nameArFallback.contains('نوافذ')) return Icons.window;
      if (nameArFallback.contains('سطح')) return Icons.roofing;
    }

    return Icons.help_outline;
  }

  Future<void> submitExternalSpecs() async {
    try {
      final Map<String, dynamic> data = {};

      for (var category in categories) {
        for (var item in category.items) {
          if (item.inputType == 'dropdown') {
            data['${item.nameAr}_id'] = selectedDropdownValues[item.id]?.value?.id;
          } else if (item.inputType == 'text') {
            data[item.nameAr] = item.getController().text;
          } else if (item.inputType == 'checkbox') {
            data[item.nameAr] = item.isChecked.value;
          }
        }
      }

      data['building_type_id'] = buildingTypeId;
      data['type'] = specType;

      print('Data to be submitted: $data');

      final response = await _apiService.post(
        '/building-specifications', // هذا endpoint الإرسال
        data,
      );

      print('Submission successful: $response');
      Get.to(() => ResidentialDetailsView());

    } catch (e) {
      print('Error submitting data: $e');
      Get.snackbar(
        'خطأ في الإرسال',
        'فشل في إرسال البيانات. يرجى التحقق من المدخلات.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {

    for (var category in categories) {
      for (var item in category.items) {
        if (item.inputType == 'text') {
          item.disposeController();
        }
      }
    }
    super.onClose();
  }
}