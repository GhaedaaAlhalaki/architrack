import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ModelDetailsController extends GetxController {

  var modelName = 'فيلا الراحة العصرية'.obs;
  var modelDescription = 'تصميم يجمع بين البساطة والفخامة مع إضاءة طبيعية ممتازة.'.obs;
  var modelImages = [
    'assets/mol.jpg',
    'assets/sala.jpg',
    'assets/sala.jpg',
  ].obs;


  var specifications = {
    'المساحة': '350 متر مربع',
    'عدد الأدوار': 'دورين',
    'غرف النوم': '4',
    'دورات المياه': '5',
    'نوع الواجهة': 'مودرن',
    'وجود مسبح': 'نعم',
    'وجود حديقة': 'نعم',
  }.obs;

  void orderModel() {
    Get.snackbar(
      'تم طلب النموذج',
      'سيتم التواصل معك بخصوص تفاصيل طلبك.',
      backgroundColor: Colors.amber.shade200,
      colorText: Colors.black87,
    );
  }
}