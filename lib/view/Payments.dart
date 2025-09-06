import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/Payments_Controller.dart';

class PaymentsScreen extends StatelessWidget {
  PaymentsScreen({super.key});
  final PaymentsController controller = Get.put(PaymentsController());

  final Color? primaryYellow = Colors.amber[600];
  final Color primaryGrey = Colors.grey.shade800;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('payments'.tr),
        centerTitle: true,
        backgroundColor: Colors.amber[600],
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: Colors.amber));
        }
        if (controller.isError.value) {
          return const Center(child: Text('حدث خطأ في جلب البيانات.', style: TextStyle(color: Colors.red)));
        }
        return _buildPaymentHistory();
      }),
      backgroundColor: Colors.white,
    );
  }

  Widget _buildPaymentHistory() {
    return Obx(() => ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.paymentHistory.length,
      itemBuilder: (context, index) {
        final payment = controller.paymentHistory[index];
        final isSelected = controller.selectedHistoryIndex.value == index;

        final amount = payment["amount"]?.toString() ?? 'N/A';
        final status = payment["status"] ?? 'N/A';
        final createdAt = payment["created_at"]?.toString() ?? 'N/A';

        return Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Column(
            children: [
              ListTile(
                leading: Icon(
                    status == "paid" ? Icons.check_circle : Icons.hourglass_empty,
                    color: status == "paid" ? Colors.green : Colors.yellow,
                    size: 30
                ),
                title: Text(
                    'pay $amount s.y'.tr,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: primaryGrey,
                        fontSize: 16)),
                subtitle: Text(
                    'status ${status == "paid".tr ? 'paid'.tr : 'waiting payment'.tr}',
                    style: TextStyle(color: primaryGrey, fontSize: 14)),
                trailing: Text(
                    createdAt.split('T')[0],
                    style: TextStyle(color: primaryGrey, fontSize: 14)),
                onTap: () => controller.selectHistory(index),
              ),
              if (isSelected)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  child: Text(
                    'تفاصيل الدفع:\nالمبلغ: $amount ر.س\nالحالة: ${status == "paid" ? 'paid'.tr : 'waiting payment'.tr}\nالتاريخ: ${createdAt.split('T')[0]}.',
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                  ),
                ),
            ],
          ),
        );
      },
    ));
  }
}