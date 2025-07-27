import 'package:architrack/controller/contract_sign_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';



class ContractSignView extends StatelessWidget {
  final controller = Get.put(ContractSignController());
  final Color mainColor = Color(0xFFFFC107);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("              توقيع العقد إلكترونيًا", textAlign: TextAlign.center),
        backgroundColor: mainColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: mainColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SingleChildScrollView(
                  child: Text(
                    "📄 ...محتوى العقد هنا",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
            Obx(() {
              return CheckboxListTile(
                value: controller.agreed.value,
                onChanged: (v) => controller.agreed.value = v ?? false,
                title: Text("أقر بأنني قرأت وفهمت بنود العقد"),
                activeColor: mainColor,
              );
            }),
            SizedBox(height: 8),
            Text("يرجى التوقيع أدناه", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Container(
              height: 150,
              decoration: BoxDecoration(
                border: Border.all(color: mainColor),
                color: Colors.white,
              ),
              child: Signature(
                controller: controller.signatureController,
                backgroundColor: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: controller.clearSignature,
                  style: TextButton.styleFrom(
                    foregroundColor: mainColor,
                  ),
                  child: Text("إعادة التوقيع"),
                ),
                Obx(() {
                  return ElevatedButton(
                    onPressed: controller.agreed.value ? controller.submitContract : null,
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
}
