import 'package:get/get.dart';

class DetailsController extends GetxController {
  // متغيرات Rx قابلة للملاحظة لتخزين بيانات المشروع
  // ستتغير هذه المتغيرات تلقائيًا عند تحديث قيمها
  var projectName = ''.obs;
  var projectPrice = ''.obs;
  var projectStartDate = ''.obs;
  var projectEndDate = ''.obs;
  var projectStatus = ''.obs;
  var internalDetails = <String>[].obs;
  var externalDetails = <String>[].obs;

  // متغير لمراقبة التبويب المحدد
  var selectedTabIndex = 0.obs;

  // دالة لتغيير التبويب
  void selectTab(int index) {
    selectedTabIndex.value = index;
  }

  // دالة لجلب بيانات المشروع من الواجهة الخلفية (الـ API)
  // حاليًا، سنستخدم بيانات وهمية (Mock Data)
  void fetchProjectDetails(int projectId) async {
    // يمكنك هنا إضافة كود جلب البيانات الفعلي من API
    // على سبيل المثال:
    // final response = await http.get(Uri.parse('your_laravel_api/projects/$projectId'));
    // if (response.statusCode == 200) {
    //   final data = json.decode(response.body);
    //   // قم بتحديث المتغيرات هنا
    // }

    // هنا نستخدم بيانات وهمية (Mock Data) لمحاكاة الاستجابة
    // يمكنك استبدال هذا الجزء بكود الربط الفعلي لاحقاً
    await Future.delayed(const Duration(seconds: 1)); // محاكاة وقت التحميل

    // تحديث المتغيرات بقيم جديدة
    projectName.value = 'مشروع فيلا الفيروز الجديد';
    projectPrice.value = '3,000,000 ريال';
    projectStartDate.value = '20/08/2024';
    projectEndDate.value = '20/08/2025';
    projectStatus.value = 'approved'; // أو 'pending'
    internalDetails.value = [
      'عدد الغرف: 5',
      'مساحة المعيشة: 150 م²',
      'نوع الأرضية: باركيه',
    ];
    externalDetails.value = [
      'الحديقة: 70 م²',
      'موقف سيارات: متوفر',
      'الإطلالة: بحرية',
    ];
  }

  // يتم استدعاء هذه الدالة تلقائياً عند تهيئة الـ Controller
  @override
  void onInit() {
    super.onInit();
    // يمكنك استدعاء دالة جلب البيانات هنا
    // fetchProjectDetails(projectId);
    // لكن بما أن الـ projectId يتم تمريره في الـ constructor،
    // سنقوم باستدعائه من الواجهة الرئيسية
  }
}