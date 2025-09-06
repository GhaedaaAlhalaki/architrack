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
  int? specificationsCount;
  int? totalPrice;

  Project({
    required this.id,
    required this.name,
    required this.status,
    required this.statusLabel,
    required this.appliedAt,
    this.startedAt,
    this.endAt,
    this.specificationsCount,
    this.totalPrice,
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
      specificationsCount: json['specifications_count'] as int?,
      totalPrice: json['total_price'] as int?,
    );
  }
}

class ProjectsController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  // قائمة المشاريع الرئيسية
  var projects = <Project>[].obs;

  // الفلتر الحالي
  var filter = 'all'.obs;

  // نص البحث
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProjects();
  }

  /// جلب المشاريع من الـ API
  Future<void> fetchProjects() async {
    try {
      final response = await _apiService.get('/projects');

      if (response['success'] == true) {
        final List<dynamic> projectList = response['data'];

        // استخدام assignAll لتحديث RxList وإشعار الـ UI مباشرة
        projects.assignAll(projectList.map((json) => Project.fromJson(json)).toList());
      } else {
        print('Failed to fetch projects. Success is not true.');
      }
    } catch (e) {
      print('Failed to fetch projects: $e');
    }
  }

  /// المشاريع بعد تطبيق الفلتر والبحث
  List<Project> get filteredProjects {
    return projects.where((project) {
      if (filter.value == 'end' && project.status != 'completed') return false;
      if (filter.value == 'endless' && project.status == 'completed') return false;
      if (searchQuery.value.isNotEmpty && !project.name.toLowerCase().contains(searchQuery.value.toLowerCase())) return false;
      return true;
    }).toList();
  }

  /// تحديث الفلتر
  void updateFilter(String newFilter) {
    filter.value = newFilter;
  }

  /// تحديث نص البحث
  void updateSearch(String query) {
    searchQuery.value = query;
  }
}
