import 'package:architrack/model/subtype_model.dart';
import 'package:get/get.dart';


class ModificationsController extends GetxController {
  // قائمة التعديلات المخزنة
  var modifications = <Modification>[].obs;

  // إرسال تعديل جديد
  void sendModification(String phaseId, String content) {
    if (content.trim().isEmpty) return;

    final modification = Modification(
      phaseId: phaseId,
      content: content.trim(),
      date: DateTime.now(),
    );
    modifications.add(modification);
  }

  // استرجاع التعديلات حسب المرحلة
  List<Modification> getModificationsByPhase(String phaseId) {
    return modifications.where((m) => m.phaseId == phaseId).toList();
  }
}
