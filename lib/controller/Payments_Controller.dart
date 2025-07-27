import 'package:get/get.dart';

class PaymentsController extends GetxController {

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


  var paymentHistory = [
    {
      "desc": "التصميم المعماري",
      "amount": "10,000 ر.س",
      "date": "2025-06-01",
    },
  ].obs;

  final paymentMethods = <Map<String, String>>[
    {"name": "بطاقة ائتمان", "icon": "credit_card"},
    {"name": "محفظة إلكترونية", "icon": "account_balance_wallet"},
    {"name": "تحويل بنكي", "icon": "account_balance"},
  ];


  var selectedStageIndex = (-1).obs;
  var selectedHistoryIndex = (-1).obs;
  var selectedPaymentMethodIndex = (-1).obs;

  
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

  void selectStage(int index) {
    selectedStageIndex.value =
    (selectedStageIndex.value == index) ? -1 : index;
  }

  void selectHistory(int index) {
    selectedHistoryIndex.value =
    (selectedHistoryIndex.value == index) ? -1 : index;
  }

  void selectPaymentMethod(int index) {
    selectedPaymentMethodIndex.value =
    (selectedPaymentMethodIndex.value == index) ? -1 : index;
  }

}
