import 'package:flutter/material.dart';
import 'package:get/get.dart';



class HomeController extends GetxController {
  
  var pageIndex = 0.obs;
  final pageController = PageController(viewportFraction: 0.8); // 👈 يعطي انكماش للصفحات الجانبية

  var currentPage = 0.obs;

  
  var searchQuery = ''.obs;

  var allProjects = [
    {
      'title': 'مشروع سكني عصري',
      'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'تصميم فيلا فاخرة',
      'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'مبنى تجاري',
      'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=800&q=80',
    },
  ];

  RxList<Map<String, String>> displayedProjects = <Map<String, String>>[].obs;

 
  final sampleModels = [
    {
      'title': 'فيلا طابقين',
      'image': 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=400&q=80',
    },
    {
      'title': 'بيت ريفي',
      'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'تصميم داخلي فاخر',
      'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'فيلا طابقين',
      'image': 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=400&q=80',
    },
  ];


  final RxList<Map<String, String>> customerWarnings = <Map<String, String>>[
  {
  'name': 'خالد العلي',
  'warning': 'تأكد من مراجعة التصميم قبل التنفيذ لتجنب التعديلات المكلفة.',
  'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=800&q=80',
  },
  {
  'name': 'سارة الأحمد',
  'warning': 'تأكد من الالتزام بالجدول الزمني مع الشركة.',
  'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=800&q=80',
  },
  ].obs;

  String userName = 'اسم المستخدم'; // اسم المستخدم من البروفايل
  String userImageUrl = 'https://your-profile-image-url.com/image.jpg'; // صورة البروفايل

  void addWarning(String warning) {
  customerWarnings.add({
  'name': userName,
  'warning': warning,
  'image': userImageUrl,
  });
  }



  @override
  void onInit() {
    super.onInit();
    
    displayedProjects.value = List.from(allProjects);

    ever(searchQuery, (_) {
      if (searchQuery.value.isEmpty) {
        displayedProjects.value = List.from(allProjects);
      } else {
        displayedProjects.value = allProjects
            .where((project) =>
            project['title']!.contains(searchQuery.value))
            .toList();
      }
    });
  }
}
