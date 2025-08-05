import 'package:get/get.dart';

import '../services/api_service.dart';


class Project {
  int id;
  String name;
  String status;
  String statusLabel;
  String appliedAt;
  String? startedAt;
  String? endAt;
  int specificationsCount;
  int totalPrice;

  Project({
    required this.id,
    required this.name,
    required this.status,
    required this.statusLabel,
    required this.appliedAt,
    this.startedAt,
    this.endAt,
    required this.specificationsCount,
    required this.totalPrice,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      statusLabel: json['status_label'],
      appliedAt: json['applied_at'],
      startedAt: json['started_at'],
      endAt: json['end_at'],
      specificationsCount: json['specifications_count'],
      totalPrice: json['total_price'],
    );
  }
}

class ProjectsController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  var projects = <Project>[].obs;
  var filter = 'الكل'.obs;
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProjects();
  }
  Future<void> fetchProjects() async {
    try {
      print('Attempting to fetch projects...');

      final response = await _apiService.get('/projects');
      print('Received response: $response');

      if (response['success'] == true) {
        final List<dynamic> projectList = response['data'];
        projects.value = projectList.map((json) => Project.fromJson(json)).toList();
        print('Projects fetched successfully: ${projects.length} projects found.');
      } else {
        print('Failed to fetch projects. Success is not true.');
      }
    } catch (e) {
      print('Failed to fetch projects: $e');
    }
  }

  List<Project> get filteredProjects {
    return projects.where((project) {
      if (filter.value == 'منتهية' && project.status != 'completed') return false;
      if (filter.value == 'غير منتهية' && project.status == 'completed') return false;
      if (searchQuery.value.isNotEmpty && !project.name.contains(searchQuery.value)) return false;
      return true;
    }).toList();
  }

  void updateFilter(String newFilter) {
    filter.value = newFilter;
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }
}