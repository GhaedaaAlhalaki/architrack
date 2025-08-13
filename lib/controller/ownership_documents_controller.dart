

import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';

import '../services/api_service.dart'; 

class OwnershipDocumentsController extends GetxController {
  final documents = {
    'صك الملكية': RxnString(),
    'صورة الهوية': RxnString(),
    'مستند إضافي': RxnString(),
  };

  final ApiService _apiService = ApiService();

  Future<void> pickDocument(String title) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );

    if (result != null && result.files.single.path != null) {
      documents[title]?.value = result.files.single.path!;
    } else {
      Get.snackbar("إلغاء", "لم يتم اختيار أي ملف");
    }
  }

  Future<Map<String, String>> _buildHeaders({
    bool authRequired = false,
  }) async {
    Map<String, String> headers = {
      "Accept": "application/json",
    };

    if (authRequired) {
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('auth_token');
      if (token != null) {
        headers["Authorization"] = "Bearer $token";
      } else {
        print("Error: Authentication token is missing.");
      }
    }
    return headers;
  }

  Future<void> sendDocuments(int projectId) async {
    bool hasSelectedDocuments = documents.values.any((doc) => doc.value != null);
    if (!hasSelectedDocuments) {
      Get.snackbar("تنبيه", "يرجى اختيار ملف واحد على الأقل.");
      return;
    }

    try {
      for (var entry in documents.entries) {
        if (entry.value.value != null) {
          String title = entry.key;
          String filePath = entry.value.value!;

         
          String fileType;
          if (title == 'صك الملكية') {
            fileType = 'deed';
          } else if (title == 'صورة الهوية') {
            fileType = 'personal_id';
          } else {
            fileType = 'other';
          }

         
          Uri uri = Uri.parse('${_apiService.baseUrl}/projects/$projectId/files');
          
          var request = http.MultipartRequest('POST', uri);

          final headers = await _buildHeaders(authRequired: true);
          request.headers.addAll(headers);

          File file = File(filePath);
          request.files.add(await http.MultipartFile.fromPath(
            'file', 
            file.path,
            filename: file.path.split('/').last,
          ));
  
          request.fields['type'] = fileType;
          request.fields['description'] = title;

          var response = await request.send();
          var responseBody = await response.stream.bytesToString();
          
          if (response.statusCode >= 200 && response.statusCode < 300) {
            print('✅ تم رفع $title بنجاح.');
          } else if (response.statusCode == 401) {
            throw Exception('غير مصرح: انتهت صلاحية الجلسة أو الرمز غير صالح.');
          } else {
            throw Exception('فشل في رفع $title. رمز الحالة: ${response.statusCode}, الرد: $responseBody');
          }
        }
      }
      Get.snackbar("نجاح", "تم إرسال الثبوتيات بنجاح");
    } catch (e) {
      Get.snackbar("خطأ", "فشل في الإرسال: $e");
      print('❌ خطأ في الإرسال: $e');
    }
  }
}
