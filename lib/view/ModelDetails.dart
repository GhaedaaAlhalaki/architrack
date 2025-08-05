import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/ModelDetails_controller.dart';


class ModelDetailsView extends StatelessWidget {
  final ModelDetailsController controller = Get.put(ModelDetailsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل النموذج'),
        centerTitle: true,
        backgroundColor: Colors.amber.shade600,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            Obx(() => Container(
              height: 300,
              child: PageView.builder(
                itemCount: controller.modelImages.length,
                itemBuilder: (context, index) {
                  return Image.asset(
                    controller.modelImages[index],
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Obx(() => Text(
                    controller.modelName.value,
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber.shade600),
                  )),
                  const SizedBox(height: 8),
                  Obx(() => Text(
                    controller.modelDescription.value,
                    style: TextStyle(
                        fontSize: 18, color: Colors.grey.shade700),
                  )),
                  const SizedBox(height: 24),


                  Card(
                    elevation: 4,
                    color: Colors.amber.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'المواصفات',
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87),
                          ),
                          const Divider(color: Colors.amber, thickness: 1),
                          const SizedBox(height: 8),
                          Obx(() => ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.specifications.length,
                            itemBuilder: (context, index) {
                              String key = controller.specifications.keys.elementAt(index);
                              String value = controller.specifications[key]!;
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.check_circle, color: Colors.amber.shade600, size: 20),
                                    const SizedBox(width: 10),
                                    Text(
                                      '$key: ',
                                      style: const TextStyle(fontWeight: FontWeight.w600),
                                    ),
                                    Text(value),
                                  ],
                                ),
                              );
                            },
                          )),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),


                  ElevatedButton(
                    onPressed: () => controller.orderModel(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade600,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'طلب نفس التصميم',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}