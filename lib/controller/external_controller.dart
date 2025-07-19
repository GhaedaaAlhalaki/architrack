import 'package:get/get.dart';

class ProjectController extends GetxController {
  var floors = ''.obs;
  var buildingArea = ''.obs;
  var elevationType = 'كلاسيك'.obs;

  var hasStore = false.obs;
  var hasIndoorParking = false.obs;
  var hasOutdoorParking = false.obs;
  var hasMenMajlis = false.obs;

  var hasFence = false.obs;
  var hasGate = false.obs;
  var gateDirection = 'أمامية'.obs;

  var hasPool = false.obs;
  var hasGarden = false.obs;
}