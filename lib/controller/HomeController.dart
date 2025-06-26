import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../view/HomePage.dart';

class HomeController extends GetxController {
  // مؤشر التنقل السفلي
  var pageIndex = 0.obs;



  // التحكم في PageView
  final pageController = PageController();
  var currentPage = 0.obs;

  // بحث
  var searchQuery = ''.obs;

  // قائمة المشاريع التي تظهر في السلايدر العلوي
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

  // نماذج جاهزة (كروت)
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
  ];

  // تحذيرات الزبائن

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
    // عرض جميع المشاريع في البداية
    displayedProjects.value = List.from(allProjects);

    // تحديث المشاريع بناءً على البحث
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
