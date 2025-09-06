import 'package:architrack/controller/contract_sign_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';

class ContractSignView extends StatelessWidget {
  final controller = Get.put(ContractSignController());
  final Color mainColor = Color(0xFFFFC107);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("توقيع العقد إلكترونيًا"),
        centerTitle: true,
        backgroundColor: mainColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ✅ الجدول يأخذ كل المساحة الممكنة ويمكن تمريره إذا لم تكفِ المساحة
            Expanded(
              child: SingleChildScrollView(
                child: Table(
                  border: TableBorder.all(color: Colors.black87, width: 1),
                  columnWidths: const {
                    0: FlexColumnWidth(1),
                    1: FlexColumnWidth(1),
                  },
                  children: [
                    TableRow(
                      decoration: BoxDecoration(color: Colors.grey.shade200),
                      children: [
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            "الطرف الأول (الزبون)",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            "الطرف الثاني (الشركة)",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    TableRow(
                      children: [
                        infoCell("اسم الزبون", controller.clientName.value),
                        infoCell("اسم الشركة", controller.companyName.value),
                      ],
                    ),
                    TableRow(
                      children: [
                        infoCell("مكان الإقامة", controller.clientLocation.value),
                        infoCell("مكان التواجد", controller.companyLocation.value),
                      ],
                    ),
                    TableRow(
                      children: [
                        infoCell("رقم الهاتف", controller.clientPhone.value),
                        infoCell("رقم الهاتف", controller.companyPhone.value),
                      ],
                    ),
                    TableRow(
                      children: [
                        infoCell("موقع العقار", controller.propertyLocation.value),
                        SizedBox.shrink(),
                      ],
                    ),
                    TableRow(
                      children: [
                        infoCell("نوع البناء", controller.propertyType.value),
                        SizedBox.shrink(),
                      ],
                    ),
                    TableRow(
                      children: [
                        infoCell("مساحة العقار", controller.propertyArea.value),
                        SizedBox.shrink(),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12),

            // ✅ Checkbox الموافقة
            Obx(() {
              return CheckboxListTile(
                value: controller.agreed.value,
                onChanged: (v) => controller.agreed.value = v ?? false,
                title: Text(
                  "أقر بأنني قرأت وفهمت بنود العقد",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                activeColor: mainColor,
                controlAffinity: ListTileControlAffinity.leading,
              );
            }),

            SizedBox(height: 12),

            // ✅ مربع التوقيع
            Container(
              height: 120, // ارتفاع مناسب لجميع الشاشات
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black87, width: 1.5),
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Signature(
                controller: controller.signatureController,
                backgroundColor: Colors.white,
              ),
            ),

            SizedBox(height: 12),

            // ✅ الأزرار
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: controller.clearSignature,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.black87,
                  ),
                  child: Text("إعادة التوقيع"),
                ),
                Obx(() {
                  return ElevatedButton(
                    onPressed: controller.agreed.value
                        ? controller.submitContract
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor,
                      foregroundColor: Colors.black,
                    ),
                    child: Text("توقيع العقد"),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Widget مساعد لإنشاء خلية بيانات في الجدول
  Widget infoCell(String label, String value) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label:",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
