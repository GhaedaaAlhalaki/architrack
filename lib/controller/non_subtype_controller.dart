import 'package:architrack/model/subtype_model.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class NonBuildingSubtypeController extends GetxController {
  var selectedType = ''.obs;

  var subtypes = <Subtype>[
    Subtype(title: 'مشفى', imagePath: 'assets/hospital.jpg', description: 'رعاية طبية شاملة'),
    Subtype(title: 'صالة مناسبات', imagePath: 'assets/sala.jpg', description:'تنظيم حفلات ومناسبات '),
    Subtype(title: 'محل تجاري', imagePath: 'assets/mahal.jpg', description: 'نشاط تجاري صغير'),
    Subtype(title: 'مصنع', imagePath: 'assets/made.png', description: 'إنتاج صناعي واسع'),

    // أضف المزيد حسب الحاجة
  ].obs;

  var filteredSubtypes = <Subtype>[].obs;

  @override
  void onInit() {
    super.onInit();
    filteredSubtypes.assignAll(subtypes);
  }

  void filterSubtypes(String query) {
    if (query.isEmpty) {
      filteredSubtypes.assignAll(subtypes);
    } else {
      filteredSubtypes.assignAll(
        subtypes.where((s) => s.title.contains(query) || s.description.contains(query)),
      );
    }
  }
}


