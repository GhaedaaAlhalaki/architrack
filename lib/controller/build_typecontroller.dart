import 'package:architrack/model/subtype_model.dart';
import 'package:architrack/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BuildingTypeController extends GetxController {
  final ApiService _apiService = ApiService();

  /// لتخزين id النوع الرئيسي المختار (سكني / غير سكني)
  final RxInt selectedParentId = 0.obs;

  /// حالة التحميل
  final RxBool isLoading = false.obs;

  /// قائمة الأنواع الفرعية المحملة (رئيسية وسكني وغير سكني)
  final RxList<Subtype> subtypes = <Subtype>[].obs;

  /// قائمة الأنواع الفرعية بعد الفلترة للبحث
  final RxList<Subtype> filteredSubtypes = <Subtype>[].obs;

  /// حفظ النوع المختار (اختياري للاستخدام في الواجهة)
  final RxString selectedTypeName = ''.obs;

  /// اختيار نوع البناء الرئيسي (سكني / غير سكني)
  void selectType(int id, String name) {
    selectedParentId.value = id;
    selectedTypeName.value = name;
  }

  /// إرسال نوع البناء (parent_id) مع التوكن (لازمة لبعض العمليات)
  Future<void> sendTypeAndNavigate(VoidCallback onSuccess) async {
    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');
      print('token=$token');

      if (token == null || token.isEmpty) {
        throw Exception('التوكن غير موجود. يرجى تسجيل الدخول أولاً.');
      }

      final response = await _apiService.post(
        '/building-types',
        {
          'parent_id': selectedParentId.value,
        },
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        authRequired: true,
      );

      print('✅ تم إرسال نوع البناء: $response');
      onSuccess();
    } catch (e) {
      print('❌ خطأ في إرسال نوع البناء: $e');
      String errorMessage = 'فشل في إرسال نوع البناء';
      if (e is Exception) {
        errorMessage = e.toString().replaceFirst('Exception: ', '');
      }
      Get.snackbar('خطأ', errorMessage,
          backgroundColor: Colors.red[100],
          colorText: Colors.red[900],
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  /// جلب الأنواع الفرعية حسب parentId من نفس API (موحد)
  Future<void> fetchSubtypes(int parentId) async {
    try {
      isLoading.value = true;

      // انتبه للـ endpoint الذي ترسله، تأكد أنه صحيح حسب الـ API عندك
      final response = await _apiService.post(
        '/building-types',
        {'parent_id': parentId},
      );

      List<dynamic> data = response['data'] ?? [];

      subtypes.value = data.map((json) => Subtype.fromJson(json)).toList();
      filteredSubtypes.assignAll(subtypes);
    } catch (e) {
      print('❌ خطأ في جلب الأنواع الفرعية: $e');
      Get.snackbar('خطأ', 'فشل في جلب الأنواع الفرعية');
    } finally {
      isLoading.value = false;
    }
  }

  /// فلترة الأنواع حسب نص البحث (على العنوان أو الوصف)
  void filterSubtypes(String query) {
    if (query.isEmpty) {
      filteredSubtypes.assignAll(subtypes);
    } else {
      filteredSubtypes.assignAll(
        subtypes.where((s) =>
            s.title.toLowerCase().contains(query.toLowerCase()) ||
            s.description.toLowerCase().contains(query.toLowerCase())),
      );
    }
  }
}
