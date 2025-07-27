import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';


class OwnershipDocumentsController extends GetxController {
  final documents = {
    'صك الملكية': RxnString(),
    'صورة الهوية': RxnString(),
    'مستند إضافي': RxnString(),
  };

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

  Future<void> sendDocuments() async {
    final docsMap = { for (var e in documents.entries) e.key: e.value.value };

    try {
      for (var entry in docsMap.entries) {
        if (entry.value != null) {
        
          print('📤 رفع ${entry.key} من المسار: ${entry.value}');
        }
      }
      Get.snackbar("نجاح", "تم إرسال الثبوتيات بنجاح");
    } catch (e) {
      Get.snackbar("خطأ", "فشل في الإرسال: $e");
    }
  }
}
