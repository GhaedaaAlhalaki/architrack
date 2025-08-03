
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/ownership_documents_controller.dart';
import 'contract_sign_view.dart';

class OwnershipDocumentsView extends StatelessWidget {
  final controller = Get.put(OwnershipDocumentsController());
  final String projectName;
 OwnershipDocumentsView({Key? key, required this.projectName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFFC107),
        // يمكنك استخدام projectName هنا في الـ AppBar إذا أردت
        title: Text(
          'إرسال ثبوتيات ملكية مشروع: ${projectName}',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50),
        child: Column(
          children: [
            Text(
              ": يرجى رفع المستندات التالية لإثبات ملكية العقار",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 16),
            ...controller.documents.entries.map((entry) {
              return Obx(() {
                final filePath = entry.value.value;
                return ListTile(
                  title: Text(entry.key),
                  subtitle: Text(
                    filePath != null ? filePath.split('/').last : 'لم يتم الإرفاق',
                    style: TextStyle(color: filePath != null ? Colors.green : Colors.red),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.attach_file),
                    onPressed: () => controller.pickDocument(entry.key),
                  ),
                );
              });
            }).toList(),
            SizedBox(height: 26),
            ElevatedButton(
              onPressed:() {
                controller.sendDocuments;
                Get.to(()=>ContractSignView());},
              child: Text("إرسال المستندات"),

            ),
          ],
        ),
      ),
    );
  }
}