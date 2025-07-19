import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';

class ContractSignController extends GetxController {
  var agreed = false.obs;
  final signatureController = SignatureController(
    penStrokeWidth: 2,
    penColor: Colors.black,
  );

  bool get hasSignature => signatureController.isNotEmpty;

  void clearSignature() {
    signatureController.clear();
  }

  Future<void> submitContract() async {
    if (!agreed.value || !hasSignature) {
      Get.snackbar("خطأ", "يجب الموافقة والتوقيع أولاً");
      return;
    }

    // 🟡 هنا تم استبدال الاتصال بـ service بطباعة بسيطة (محاكاة للإرسال)
    print("✅ تم توقيع العقد من المستخدم");
    
    Get.snackbar("نجاح", "تم توقيع العقد بنجاح");
  }

  @override
  void onClose() {
    signatureController.dispose();
    super.onClose();
  }
}
