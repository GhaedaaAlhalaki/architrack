import 'package:get/get.dart';

class PaymentsController extends GetxController {
  // بيانات مراحل المشروع مع حالة الدفع
  var projectStages = [
    {
      "name": "التصميم المعماري",
      "amount": "10,000 ر.س",
      "status": "مدفوع",
    },
    {
      "name": "التصميم الإنشائي",
      "amount": "15,000 ر.س",
      "status": "بانتظار الدفع",
    },
    {
      "name": "التوثيقات القانونية",
      "amount": "5,000 ر.س",
      "status": "بانتظار الدفع",
    },
  ].obs;

  // سجل المدفوعات (تاريخ، المرحلة، المبلغ)
  var paymentHistory = [
    {
      "desc": "التصميم المعماري",
      "amount": "10,000 ر.س",
      "date": "2025-06-01",
    },
  ].obs;

  // طرق الدفع
  final paymentMethods = <Map<String, String>>[
    {"name": "بطاقة ائتمان", "icon": "credit_card"},
    {"name": "محفظة إلكترونية", "icon": "account_balance_wallet"},
    {"name": "تحويل بنكي", "icon": "account_balance"},
  ];


  // لتحكم أي تبويب مفتوح من تفاصيل كل قسم (مثلاً تفاصيل مرحلة معينة)
  var selectedStageIndex = (-1).obs;
  var selectedHistoryIndex = (-1).obs;
  var selectedPaymentMethodIndex = (-1).obs;

  // دالة لدفع مرحلة معينة (تغيير الحالة وإضافة للسجل)
  void payStage(int index) {
    if (projectStages[index]["status"] == "بانتظار الدفع") {
      projectStages[index]["status"] = "مدفوع";
      paymentHistory.add({
        "desc": projectStages[index]["name"]as String,
        "amount": projectStages[index]["amount"]as String,
        "date": DateTime.now().toString().split(" ")[0],
      });
      projectStages.refresh();
      paymentHistory.refresh();
    }
  }

  // دالة لتحديد المرحلة المختارة (لعرض التفاصيل)
  void selectStage(int index) {
    selectedStageIndex.value =
    (selectedStageIndex.value == index) ? -1 : index;
  }

  // دالة لتحديد سجل الدفع المختار (لعرض التفاصيل)
  void selectHistory(int index) {
    selectedHistoryIndex.value =
    (selectedHistoryIndex.value == index) ? -1 : index;
  }

  // دالة لتحديد طريقة الدفع المختارة (لعرض التفاصيل)
  void selectPaymentMethod(int index) {
    selectedPaymentMethodIndex.value =
    (selectedPaymentMethodIndex.value == index) ? -1 : index;
  }

}
