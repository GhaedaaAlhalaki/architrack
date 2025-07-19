import 'package:get/get.dart';

class PhaseData {
  final String title;
  final String tip;
  final String note;
  final List<String> attachments;

  PhaseData({
    required this.title,
    required this.tip,
    required this.note,
    required this.attachments,
  });
}

class ProjectStatusController extends GetxController {
  var currentPhaseIndex = 2.obs; // البداية من المرحلة الثالثة كمثال
  var isAdmin = true.obs; // غيّرها حسب نوع المستخدم (مهندس / عميل)

  List<PhaseData> phases = [
    PhaseData(
      title: 'استلام الطلب',
      tip: 'تأكد من وضوح الطلبات قبل التنفيذ.',
      note: 'يرجى إرسال جميع الوثائق المطلوبة للبدء.',
      attachments: ['order_details.pdf'],
    ),
    PhaseData(
      title: 'تخطيط أولي',
      tip: 'الخطة الجيدة تقلل الأخطاء.',
      note: 'يرجى مراجعة توزيع الغرف في المسقط الأفقي.',
      attachments: ['ground_floor_plan.jpg'],
    ),
    PhaseData(
      title: 'تنفيذ الأساسات',
      tip: 'الأساسات هي الأساس!',
      note: 'تم بدء الحفر وفق المخطط المعتمد.',
      attachments: ['foundation_report.pdf'],
    ),
    PhaseData(
      title: 'الهيكل الإنشائي',
      tip: 'الهيكل يجب أن يحقق السلامة.',
      note: 'يرجى التحقق من سلامة الأعمدة قبل الصب.',
      attachments: ['structure_notes.pdf'],
    ),
    PhaseData(
      title: 'التشطيبات',
      tip: 'تشطيب دقيق يرضي العميل.',
      note: 'يجب التنسيق مع العميل لاختيار الألوان.',
      attachments: ['finishing_options.pdf'],
    ),
    PhaseData(
      title: 'التسليم النهائي',
      tip: 'تم الإنجاز بنجاح!',
      note: 'تم إغلاق المشروع بعد موافقة العميل.',
      attachments: ['final_report.pdf'],
    ),
  ];
}
