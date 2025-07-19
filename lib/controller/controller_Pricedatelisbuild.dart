import 'package:get/get.dart';

class SummaryController extends GetxController {
  var type = 'residential'.obs;

  var internalSpecs = <String, String>{
    'عدد الغرف': '4',
    'ارتفاع السقف': '3 متر',
    'نظام التكييف': 'مركزي',
  }.obs;

  var externalSpecs = <String, String>{
    'نوع الواجهة': 'حجر',
    'موقف سيارة': 'نعم',
  }.obs;

  var totalPrice = 280000.0.obs;

  void goToEditInternal() {
    if (type.value == 'residential') {
      Get.toNamed('/residentialDetails');
    } else {
      Get.toNamed('/nonResidentialDetails');
    }
  }

  void goToEditExternal() {
    if (type.value == 'residential') {
      Get.toNamed('/externalDetails');
    } else {
      Get.toNamed('/nonExternalDetails');
    }
  }

  void confirmPrice() {
    Get.snackbar("تم", "تمت الموافقة على السعر بنجاح");
    // يمكنك إضافة إرسال البيانات للسيرفر هنا مستقبلاً
  }
}
