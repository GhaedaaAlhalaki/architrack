import 'package:architrack/model/subtype_model.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class BuildingSubtypeController extends GetxController {
  var selectedType = ''.obs;

  var subtypes = <Subtype>[
    Subtype(title: 'فيلا', imagePath: 'assets/villa.jpeg', description: 'بيت مستقل فخم'),
    Subtype(title: 'شقة', imagePath: 'assets/villa.jpeg', description: 'وحدة سكنية عائلية'),
    //
    //Subtype(title: 'محل تجاري', imagePath: 'assets/villa.jpeg', description: 'نشاط تجاري صغير'),
   // Subtype(title: 'مصنع', imagePath: 'assets/villa.jpeg', description: 'إنتاج صناعي واسع'),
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


