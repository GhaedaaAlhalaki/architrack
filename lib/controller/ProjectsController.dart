import 'package:get/get.dart';

class Project {
  String name;
  bool isFinished;
  DateTime startDate;
  DateTime? endDate;
  int progress;
  String description;

  Project({
    required this.name,
    required this.isFinished,
    required this.startDate,
    this.endDate,
    required this.progress,
    required this.description,
  });
}

class ProjectsController extends GetxController {
  var projects = <Project>[
    Project(
      name: 'فيلا لبابة الدبيس',
      isFinished: false,
      startDate: DateTime(2025, 3, 15),
      endDate: null,
      progress: 60,
      description: 'اكساء خارجي بالحجر البازلتي.',
    ),
    Project(
      name: 'الهندسة المدنية',
      isFinished: true,
      startDate: DateTime(2024, 11, 1),
      endDate: DateTime(2025, 2, 28),
      progress: 100,
      description: 'إنشاء الأساسات والهياكل الخرسانية.',
    ),
    Project(
      name: 'مركز ترفيهي',
      isFinished: false,
      startDate: DateTime(2025, 4, 5),
      endDate: null,
      progress: 40,
      description: 'إعداد التصاميم الانشائية.',
    ),
  ].obs;
  var filter = 'الكل'.obs;
  var searchQuery = ''.obs;

  List<Project> get filteredProjects {
    return projects.where((project) {
      
      if (filter.value == 'منتهية' && !project.isFinished) return false;
      if (filter.value == 'غير منتهية' && project.isFinished) return false;
    
      if (searchQuery.value.isNotEmpty &&
          !project.name.contains(searchQuery.value)) return false;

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
