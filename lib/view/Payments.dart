import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/Payments_Controller.dart';

class PaymentsScreen extends StatelessWidget {
  final PaymentsController controller = Get.put(PaymentsController());

  final Color? primaryYellow =  Colors.yellow.shade700;
  final Color primaryGrey = Colors.grey.shade800;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          elevation: 4,
          backgroundColor: Colors.amber[600],
          title: const Text(
            'مدفوعات المشروع',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
          iconTheme: const IconThemeData(color: Colors.black),

          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),  
            child: TabBar(
              isScrollable: true, 
              indicatorColor: Colors.black,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey.shade700,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              tabs: const [
                Tab(
                  child: Text(
                    'مراحل\nالمشروع',
                    textAlign: TextAlign.center,
                  ),
                ),
                Tab(
                  child: Text(
                    'سجل\nالمدفوعات',
                    textAlign: TextAlign.center,
                  ),
                ),
                Tab(
                  child: Text(
                    'طرق\nالدفع',
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),


        body: TabBarView(
          children: [
            _buildProjectStages(),
            _buildPaymentHistory(),
            _buildPaymentMethods(),
          ],
        ),
        backgroundColor: Colors.white,
      ),
    );
  }

  Widget _buildProjectStages() {
    return Obx(() => ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.projectStages.length,
      itemBuilder: (context, index) {
        final stage = controller.projectStages[index];
        final isSelected = controller.selectedStageIndex.value == index;

        return Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Column(
            children: [
              ListTile(
                leading: _stageIcon(stage["status"]),
                title: Text(
                  stage["name"] ?? '',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: primaryGrey,
                      fontSize: 18),
                ),
                subtitle: Text('المبلغ: ${stage["amount"]} ر.س',
                    style: TextStyle(color: primaryGrey, fontSize: 14)),
                trailing: stage["status"] == "مدفوع"
                    ? const Icon(Icons.check_circle, color: Colors.green, size: 28)
                    : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryYellow,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                  onPressed: () => controller.payStage(index),
                  child: const Text(
                    'ادفع الآن',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),
                onTap: () => controller.selectStage(index),
              ),
              if (isSelected)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  child: Text(
                    'تفاصيل المرحلة: ${stage["name"]}\nمبلغ الدفع: ${stage["amount"]} ر.س\nالحالة: ${stage["status"]}',
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                  ),
                ),
            ],
          ),
        );
      },
    ));
  }

  Widget _buildPaymentHistory() {
    return Obx(() => ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.paymentHistory.length,
      itemBuilder: (context, index) {
        final payment = controller.paymentHistory[index];
        final isSelected = controller.selectedHistoryIndex.value == index;

        return Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.receipt_long, color: Colors.yellow, size: 30),
                title: Text(payment["desc"] ?? '',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: primaryGrey,
                        fontSize: 16)),
                subtitle: Text('المبلغ: ${payment["amount"]} ر.س',
                    style: TextStyle(color: primaryGrey, fontSize: 14)),
                trailing: Text(payment["date"] ?? '',
                    style: TextStyle(color: primaryGrey, fontSize: 14)),
                onTap: () => controller.selectHistory(index),
              ),
              if (isSelected)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  child: Text(
                    'تم دفع مبلغ ${payment["amount"]} ر.س للمرحلة "${payment["desc"]}" بتاريخ ${payment["date"]}.',
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                  ),
                ),
            ],
          ),
        );
      },
    ));
  }

  Widget _buildPaymentMethods() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() {
            final selectedIndex = controller.selectedPaymentMethodIndex.value;
            return Text(
              selectedIndex == -1
                  ? 'يرجى اختيار طريقة الدفع'
                  : 'تم اختيار طريقة الدفع التالية:',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: Colors.black,
              ),
            );
          }),
          const SizedBox(height: 16),

          
          Expanded(
            child: ListView.builder(
              itemCount: controller.paymentMethods.length,
              itemBuilder: (context, index) {
                final method = controller.paymentMethods[index];

                IconData icon;
                switch (method["icon"]) {
                  case "credit_card":
                    icon = Icons.credit_card;
                    break;
                  case "account_balance_wallet":
                    icon = Icons.account_balance_wallet;
                    break;
                  case "account_balance":
                    icon = Icons.account_balance;
                    break;
                  default:
                    icon = Icons.payment;
                }

                return Obx(() {
                  final isSelected = controller.selectedPaymentMethodIndex.value == index;

                  return GestureDetector(
                    onTap: () => controller.selectPaymentMethod(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(vertical: 8), 
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryYellow : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: isSelected
                            ? [
                          BoxShadow(
                            color: primaryYellow!.withOpacity(0.6),
                            blurRadius: 12,
                            spreadRadius: 1,
                          ),
                        ]
                            : [],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            icon,
                            size: 48,
                            color: isSelected ? Colors.black : primaryGrey,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  method["name"] ?? '',
                                  style: TextStyle(
                                    color: isSelected ? Colors.black : primaryGrey,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                if (isSelected)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text(
                                      'اختر طريقة الدفع هذه لإتمام مدفوعات مشروعك بسهولة وأمان.',
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                });
              },
            ),
          ),
        ],
      ),
    );
  }


  Icon _stageIcon(String? status) {
    switch (status) {
      case "مدفوع":
        return const Icon(Icons.check_circle, color: Colors.green, size: 30);
      case "بانتظار الدفع":
        return Icon(Icons.payment, color: primaryYellow, size: 30);
      default:
        return Icon(Icons.hourglass_empty, color: Colors.grey, size: 30);
    }
  }
}
