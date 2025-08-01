
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/controller_Pricedatelisbuild.dart';
import '../view/external_details.dart';
import '../view/internal_details.dart';
import 'ownership_documents.dart';


class PriceScreen extends StatelessWidget {

  final PricingController controller = Get.find<PricingController>();

  PriceScreen({Key? key}) : super(key: key);

  String _formatValueForDisplay(dynamic value) {
    if (value == true) {
      return 'نعم';
    } else if (value == false) {
      return 'لا';
    } else if (value == null || value.toString().isEmpty) {
      return 'لم يتم التحديد';
    }
    return value.toString();
  }


  Widget _buildSpecsCard(String title, List<Map<String, dynamic>> specs, VoidCallback onEditPressed) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple[800],
                    )),
                TextButton(
                  onPressed: onEditPressed,
                  child: Text(
                    'تعديل',
                    style: TextStyle(
                        color: Colors.amber[600],
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                )
              ],
            ),
            Divider(color: Colors.amber[600], thickness: 1.5, height: 25),
            const SizedBox(height: 10),
            ...specs.map((spec) {
              final String specName = spec['name_ar']?.toString() ?? 'غير معروف';
              final dynamic specValue = spec['value'];
              final double? specPrice = spec['price'] is num ? (spec['price'] as num).toDouble() : null;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(specName,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 17, color: Colors.black87)),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                          _formatValueForDisplay(specValue),
                          textAlign: TextAlign.right,
                          style: const TextStyle(fontSize: 17, color: Colors.blueGrey)),
                    ),
                    if (specPrice != null)
                      Expanded(
                        flex: 1,
                        child: Text(
                            '${specPrice.toStringAsFixed(2)} SR',
                            textAlign: TextAlign.right,
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.green[700])),
                      ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.amber[600],
        title: const Text('ملخص المواصفات والتسعير',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 700),
                curve: Curves.elasticOut,
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: const Icon(Icons.arrow_back_ios, size: 24),
                  );
                },
              ),
              onPressed: () {
                Get.back();
              },
            );
          },
        ),
      ),
      body: Obx(() {

        final List<Map<String, dynamic>> externalSpecsForDisplay = controller.allSpecifications.where((spec) => spec['type'] == 'external').toList();
        final List<Map<String, dynamic>> internalSpecsForDisplay = controller.allSpecifications.where((spec) => spec['type'] == 'internal').toList();

        final totalPrice = controller.calculatedTotalPrice.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            children: [

              _buildSpecsCard('المواصفات الخارجية', externalSpecsForDisplay, () {
                Get.to(() => ExternalSpecsPage(), arguments: {
                  'buildingTypeId': controller.buildingTypeId,
                  'type': 'external',
                  'existingSpecs': controller.allSpecifications,
                });
              }),

              _buildSpecsCard('المواصفات الداخلية', internalSpecsForDisplay, () {
                Get.to(() => InternalSpecsPage(), arguments: {
                  'buildingTypeId': controller.buildingTypeId,
                  'type': 'internal',
                  'existingSpecs': controller.allSpecifications,
                });
              }),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('السعر الإجمالي:',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
                    Text('${totalPrice.toStringAsFixed(2)} SR',
                        style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.green)),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber[600],
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 8,
                  ),
                  onPressed: () {
                    print('Confirm Order button pressed! Attempting to call submitAllSpecificationsToBackend()...');
                    controller.submitAllSpecificationsToBackend();
                    Get.to(() => OwnershipDocumentsView());
                  },
                  child: const Center(
                    child: Text(
                      'تأكيد الطلب',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      }),
    );
  }
}