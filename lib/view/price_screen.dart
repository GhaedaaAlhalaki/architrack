import 'package:architrack/controller/controller_Pricedatelisbuild.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class FinalSummaryView extends StatelessWidget {
  final controller = Get.put(SummaryController());

  Widget buildSpecList(String title, Map<String, String> specs, VoidCallback onEdit) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: onEdit, child: Text("تعديل")),
              ],
            ),
            ...specs.entries.map((e) => ListTile(
              title: Text(e.key),
              trailing: Text(e.value),
            )),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("مراجعة المواصفات والسعر"),
        backgroundColor: Color(0xFFFFC107),
      ),
      body: Obx(() {
        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              buildSpecList("المواصفات الداخلية", controller.internalSpecs, controller.goToEditInternal),
              buildSpecList("المواصفات الخارجية", controller.externalSpecs, controller.goToEditExternal),
              SizedBox(height: 20),
              Text(
                "💰 السعر الإجمالي: ${controller.totalPrice.value.toStringAsFixed(0)} ريال",
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    onPressed: controller.goToEditInternal,
                    child: Text("تعديل المواصفات"),
                  ),
                  ElevatedButton(
                    onPressed: controller.confirmPrice,
                    child: Text("موافقة على السعر"),
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFFC107)),
                  ),
                ],
              )
            ],
          ),
        );
      }),
    );
  }
}
