
import 'package:get/get.dart';
import '../services/api_service.dart';

class DetailsController extends GetxController {
  final ApiService _apiService = ApiService();

  var projectName = ''.obs;
  var projectPrice = ''.obs;
  var projectStartDate = ''.obs;
  var projectEndDate = ''.obs;
  var projectStatus = ''.obs;
  var mainBuildingType = ''.obs;
  var subBuildingType = ''.obs;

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
        projectPrice.value = projectData['total_price'] != null ? '${projectData['total_price']} ريال' : 'N/A';
        projectStatus.value = projectData['status'] ?? 'N/A';

        // قم بالوصول إلى البيانات الجديدة من كائن building_type
        if (projectData['building_type'] != null) {
          mainBuildingType.value = projectData['building_type']['parent']?['name_ar'] ?? 'N/A';
          subBuildingType.value = projectData['building_type']['name_ar'] ?? 'N/A';
        } else {
          mainBuildingType.value = 'N/A';
          subBuildingType.value = 'N/A';
        }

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
            .where((spec) => spec['building_specification']['type'] == 'interior')
            .map<String>((spec) => spec['building_specification']['name_ar'].toString())
            .toList();
        internalDetails.value = internalSpecs;

        final externalSpecs = (projectData['specifications'] as List)
            .where((spec) => spec['building_specification']['type'] == 'exterior')
            .map<String>((spec) => spec['building_specification']['name_ar'].toString())
            .toList();
        externalDetails.value = externalSpecs;
      }
    } catch (e) {
      print('Error fetching project details: $e');
    }
  }
}