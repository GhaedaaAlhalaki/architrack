import 'dart:io';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  var isEditing = false.obs;

  var name = "محمد ".obs;
  var email = "moh.alotaibi@email.com".obs;
  var phone = "+966 500 987 654".obs;
  var city = "جدة".obs;
  var type = "فرد".obs;
  var address = "حي الشاطئ – جدة".obs;

  var profileImage = Rx<File?>(null);

  // قائمة المشاريع المسلمة
  var deliveredProjects = <String>[
    'مشروع بناء في الرياض - تم التسليم',
    'تصميم داخلي لفلة - تم التسليم',
    'إعادة ترميم واجهة منزل - تم التسليم',
  ].obs;

  // حالة ظهور المشاريع
  var showProjects = false.obs;

  void toggleEdit() {
    isEditing.value = !isEditing.value;
  }

  void toggleProjectsVisibility() {
    showProjects.value = !showProjects.value;
  }

  void saveProfile({
    required String newName,
    required String newEmail,
    required String newPhone,
    required String newCity,
    required String newType,
    required String newAddress,
    File? newImage,
  }) {
    name.value = newName;
    email.value = newEmail;
    phone.value = newPhone;
    city.value = newCity;
    type.value = newType;
    address.value = newAddress;
    if (newImage != null) profileImage.value = newImage;
    isEditing.value = false;
  }
}
