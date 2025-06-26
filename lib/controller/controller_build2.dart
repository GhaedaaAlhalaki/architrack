// import 'package:get/get.dart';

// class NonResidentialDetailsController extends GetxController {
//   var ceilingHeightType = 'عادي'.obs;
//   var customHeight = ''.obs;

//   var roomCounts = <String, RxInt>{
//     'غرف إدارية': 2.obs,
//     'دورات مياه': 2.obs,
//     'صالة': 1.obs,
//     'مطبخ': 1.obs,
//     'غرف صيانة': 1.obs,
//   };

//   var selectedFeatures = <String, RxBool>{
//     'غرفة للموظفين': false.obs,
//     'كاميرات مراقبة': false.obs,
//     'نظام صوتي داخلي': false.obs,
//     'تدفئة': false.obs,
//   };

//   var customAdditions = ''.obs;

//   void increment(String key) => roomCounts[key]?.value++;
//   void decrement(String key) {
//     if (roomCounts[key]!.value > 0) roomCounts[key]?.value--;
//   }

//   void toggleFeature(String key) => selectedFeatures[key]?.toggle();
// }


import 'package:get/get.dart';

class NonResidentialDetailsController extends GetxController {
  var editMode = true.obs; // true = تعديل، false = عرض فقط

  var ceilingHeightType = 'عادي'.obs;
  var customHeight = ''.obs;

  var roomCounts = <String, RxInt>{
    'غرف إدارية': 2.obs,
    'دورات مياه': 2.obs,
    'صالة': 1.obs,
    'مطبخ': 1.obs,
    'غرف صيانة': 1.obs,
  };

  var selectedFeatures = <String, RxBool>{
    'غرفة للموظفين': false.obs,
    'كاميرات مراقبة': false.obs,
    'نظام صوتي داخلي': false.obs,
    'تدفئة': false.obs,
  };

  var customAdditions = ''.obs;

  void increment(String key) {
    if (editMode.value) {
      roomCounts[key]?.value++;
    }
  }

  void decrement(String key) {
    if (editMode.value && roomCounts[key]!.value > 0) {
      roomCounts[key]?.value--;
    }
  }

  void toggleFeature(String key) {
    if (editMode.value) {
      selectedFeatures[key]?.toggle();
    }
  }
}
