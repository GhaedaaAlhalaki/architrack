import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';

class ContractSignController extends GetxController {
  // ✅ حالة الموافقة
  var agreed = false.obs;

  // ✅ التحكم بالتوقيع
  final signatureController = SignatureController(
    penStrokeWidth: 2,
    penColor: Colors.black,
  );

  // ---------------- بيانات الطرف الأول (الزبون) ----------------
  var clientName = "أحمد محمد".obs;
  var clientLocation = "دمشق - المزة".obs;
  var clientPhone = "099999999".obs;
  var propertyLocation = "مشروع دمر".obs;
  var propertyType = "فيلا".obs;
  var propertyArea = "350 م²".obs;

  // ---------------- بيانات الطرف الثاني (الشركة) ----------------
  var companyName = "Architrack Engineering".obs;
  var companyLocation = "دمشق - أبو رمانة".obs;
  var companyPhone = "0112345678".obs;

  // ✅ هل هناك توقيع؟
  bool get hasSignature => signatureController.isNotEmpty;

  // ✅ إعادة التوقيع
  void clearSignature() {
    signatureController.clear();
  }

  // ✅ إرسال العقد
  Future<void> submitContract() async {
    if (!agreed.value) {
      Get.snackbar("خطأ", "يجب الموافقة على بنود العقد أولاً");
      return;
    }

    if (!hasSignature) {
      Get.snackbar("خطأ", "يجب توقيع العقد أولاً");
      return;
    }

    // هنا يمكن إرسال البيانات إلى backend
    print("✅ تم توقيع العقد من المستخدم: ${clientName.value}");
    Get.snackbar("نجاح", "تم توقيع العقد بنجاح");
  }

  @override
  void onClose() {
    signatureController.dispose();
    super.onClose();
  }
}
