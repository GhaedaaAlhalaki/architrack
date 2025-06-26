import 'package:flutter/material.dart';
import 'package:get/get.dart';
class ConsultationController extends GetxController {
  var consultationText = ''.obs;

  void submitConsultation() {
    if (consultationText.value.trim().isEmpty) {
      Get.snackbar("خطأ", "يرجى كتابة الاستشارة قبل الإرسال",
          backgroundColor: Colors.red[100],
          colorText: Colors.red[900],
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    Get.defaultDialog(
      title: "تأكيد الإرسال",
      middleText: "هل أنت متأكد أنك تريد إرسال هذه الاستشارة؟",
      textConfirm: "نعم",
      textCancel: "إلغاء",
      confirmTextColor: Colors.white,
      buttonColor: Colors.amber[600],
      onConfirm: () {
        Get.back(); // إغلاق النافذة
        Get.snackbar("تم الإرسال", "تم استلام استشارتك بنجاح",
            backgroundColor: Colors.green[100],
            colorText: Colors.green[900],
            snackPosition: SnackPosition.BOTTOM);
        consultationText.value = '';
      },
    );
  }
}