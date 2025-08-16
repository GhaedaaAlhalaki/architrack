import 'package:get/get.dart';
import '../services/api_service.dart';

class DetailsController extends GetxController {
  final ApiService _apiService = ApiService();

  var projectName = ''.obs;
  var projectPrice = ''.obs;
  var projectStartDate = ''.obs;
  var projectEndDate = ''.obs;
  var projectStatus = ''.obs;
  var internalDetails = <String>[].obs;
  var externalDetails = <String>[].obs;

  var selectedTabIndex = 0.obs;

  void selectTab(int index) {
    selectedTabIndex.value = index;
  }

  void fetchProjectDetails(int projectId) async {
    try {

      final response = await _apiService.get('/projects/$projectId');

      if (response.containsKey('data')) {
        final projectData = response['data'];


        projectName.value = projectData['name'] ?? 'N/A';
        projectPrice.value = projectData['total_price'] != null
            ? '${projectData['total_price']} ريال'
            : 'N/A';
        projectStatus.value = projectData['status'] ?? 'N/A';

        if (projectData['started_at'] != null) {
          projectStartDate.value = projectData['started_at'].toString().split('T')[0];
        } else {
          projectStartDate.value = 'N/A';
        }
        if (projectData['end_at'] != null) {
          projectEndDate.value = projectData['end_at'].toString().split('T')[0];
        } else {
          projectEndDate.value = 'N/A';
        }

        final internalSpecs = (projectData['specifications'] as List)
            .where((spec) => spec['building_specification']['type_label'] == 'Interior')
            .toList();
        final externalSpecs = (projectData['specifications'] as List)
            .where((spec) => spec['building_specification']['type_label'] == 'Exterior')
            .toList();

        internalDetails.value = internalSpecs
            .map((spec) =>
        '${spec['building_specification']['name_ar']}: ${spec['display_value']}')
            .toList();
        externalDetails.value = externalSpecs
            .map((spec) =>
        '${spec['building_specification']['name_ar']}: ${spec['display_value']}')
            .toList();
      }
    } catch (e) {

      print('Failed to fetch project details: $e');

    }
  }

  @override
  void onInit() {
    super.onInit();

  }
}