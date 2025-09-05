import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/api_service.dart';

class HomeController extends GetxController {
  var pageIndex = 0.obs;
  final pageController = PageController(viewportFraction: 0.8);

  RxList<Map<String, String>> sampleModels = <Map<String, String>>[].obs;

  var displayedProjects = <Map<String, dynamic>>[].obs;

  final ApiService _apiService = Get.find<ApiService>();  var currentPage = 0.obs;
  var searchQuery = ''.obs;
  var isLoading = false.obs;
  var hasError = false.obs;
  var errorMessage = ''.obs;

  // تحذيرات العملاء



  var customerWarnings = <Map<String, dynamic>>[].obs;
  String userName = 'اسم المستخدم';


  Future<void> fetchdisplayedProjects() async {
    try {
      final response = await _apiService.get('/latest-works');
      print('📥 API Response Data: ${response['data']}');

      if (response['data'] != null) {
        final List data = response['data'] as List;

        displayedProjects.value = data.map((item) {
          return {
            'title': item['title'] ?? 'بدون عنوان',
            // ✅ استخدم الرابط كما هو
            'image': item['image'] ?? '',
          };
        }).toList();
      }
    } catch (e) {
      print('❌ Failed to fetch latest works: $e');
    }
  }


  Future<void> fetchSampleModels() async {
    try {
      // تمرير مسار API فقط
      final response = await _apiService.get('/available-model-projects');

      // ✅ هذا السطر يطبع الاستجابة الكاملة من الخادم
      print('✅ API Response: $response');

      // التحقق من أن الاستجابة تحتوي على مفتاح 'data'
      if (response.containsKey('data')) {
        final List<dynamic> projects = response['data'];

        // ✅ هذا السطر يطبع قائمة المشاريع فقط
        print('✅ Projects Data: $projects');

        final List<Map<String, String>> fetchedModels = projects.map((project) {
          return {
            // هنا يتم تحديد أسماء المفاتيح من استجابة الـ JSON
            // (مثل: 'name', 'main_image')
            'title': project['name'].toString(),
            'image': project['main_image'].toString(),
          };
        }).toList();

        // تحديث القائمة المراقبة بالبيانات الجديدة
        sampleModels.value = fetchedModels;
      } else {
        // ❌ رسالة خطأ في حالة عدم وجود مفتاح 'data'
        print('❌ Error: The response does not contain a "data" key.');
      }
    } catch (e) {
      // ❌ رسالة خطأ في حالة فشل الاتصال
      Get.snackbar('خطأ', 'فشل في جلب النماذج الجاهزة',
          snackPosition: SnackPosition.BOTTOM);
      print('❌ API Error: $e');
    }
  }

  Future<void> fetchCustomerWarnings() async {
    try {
      isLoading.value = true;
      hasError.value = false;

      final response = await _apiService.get('/client-warnings'); // ✅ غيّر للمسار الصحيح

      print("📥 Warnings API Response: $response");

      if (response['data'] != null) {
        final List data = response['data'] as List;

        customerWarnings.value = data.map((item) {
          return {
            'name': item['client_name'] ?? 'غير معروف',
            'warning': item['subject'] ?? '',
            'image': item['client_image'] ?? 'https://via.placeholder.com/150',
            'date': item['created_at'] ?? '',
          };
        }).toList();
      } else {
        customerWarnings.clear();
      }
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'فشل في جلب التحذيرات: $e';
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> addWarning(String warning) async {
    try {
      final response = await _apiService.post(
        '/client-warnings/store',
        {
          'subject': warning, // ✅ الحقل الصحيح حسب الـ API
        },
      );

      print("📤 Add Warning Response: $response");

      if (response['success'] == true) {
        // أضف التحذير الجديد محليًا عشان يظهر مباشرة
        customerWarnings.insert(0, {
          'name': userName,
          'warning': warning,
          'date': DateTime.now().toIso8601String(),
        });

        Get.snackbar(
          'نجاح',
          'تمت إضافة التحذير بنجاح',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          'خطأ',
          response['message'] ?? 'فشل في إضافة التحذير',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      print("❌ Error adding warning: $e");
      Get.snackbar(
        'خطأ',
        'حدث خطأ أثناء إضافة التحذير',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }


  @override
  void onInit() {
    super.onInit();
    fetchdisplayedProjects();
    fetchSampleModels();
    fetchCustomerWarnings();
  }
}
