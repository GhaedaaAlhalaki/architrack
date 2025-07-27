
import 'package:architrack/view/payment_phase_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/InternatDetails_controller.dart';
import '../controller/external_controller.dart';



class FinalSummaryView extends StatelessWidget {
  final InternalSpecsController internalController = Get.find<InternalSpecsController>();
  final ExternalSpecsController externalController = Get.find<ExternalSpecsController>();

  FinalSummaryView({super.key});

  Widget _buildSpecsCard(String title, Map<String, String> specs) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD9A500), // أصفر داكن
                )),
            const Divider(color: Color(0xFFD9A500), thickness: 1.2),
            const SizedBox(height: 10),
            ...specs.entries.map((entry) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(entry.key,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 16)),
                      Flexible(
                          child: Text(entry.value,
                              textAlign: TextAlign.right,
                              style: const TextStyle(fontSize: 16))),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final internalSpecs = internalController.collectInternalSpecs();
   // final externalSpecs = externalController.collectExternalSpecs();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFD9A500), // أصفر داكن
        title: const Text('ملخص المواصفات',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          children: [
            _buildSpecsCard('المواصفات الداخلية', internalSpecs),
           // _buildSpecsCard('المواصفات الخارجية', externalSpecs),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD9A500), // أصفر داكن
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 3,
                ),
                onPressed: () {
                   Get.to(() => PaymentPhaseView());
                },
                child: const Center(
                  child: Text(
                    'تم حفظ التفاصيل',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFD9A500)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Get.back();
                },
                child: const Center(
                  child: Text(
                    'تعديل المواصفات',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFD9A500)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
