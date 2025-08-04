import 'package:architrack/view/projectstatus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/DetiailsShow_controller.dart';
import 'ownership_documents.dart';

class DetailsScreen extends StatelessWidget {
  final String projectStatus;
  final int projectId;

  DetailsScreen({super.key, required this.projectStatus, required this.projectId});

  final controller = Get.put(DetailsController());

  final Color accentColor = Colors.amber[600]!;

  final List<String> internalDetails = const [
    'عدد الغرف: 4',
    'مساحة المعيشة: 120 م²',
    'نوع الأرضية: رخام',
  ];

  final List<String> externalDetails = const [
    'الحديقة: 50 م²',
    'موقف سيارات: متوفر',
    'الإطلالة: بحرية',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.amber.shade600, Colors.amber.shade400],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text('تفاصيل المشروع', style: TextStyle(color: Colors.white),),
        centerTitle: true,

      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          _buildTabSelector(),
          const SizedBox(height: 16),
          Expanded(child: _buildAnimatedDetailsList()),
          _buildBottomButtons(),
        ],
      ),
    );
  }

  Widget _buildTabSelector() {
    return Obx(() {
      final index = controller.selectedTabIndex.value;
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildTabButton('تفاصيل داخلية', Icons.home, 0, isSelected: index == 0),
          const SizedBox(width: 12),
          _buildTabButton('تفاصيل خارجية', Icons.park, 1, isSelected: index == 1),
        ],
      );
    });
  }

  Widget _buildTabButton(String label, IconData icon, int index, {required bool isSelected}) {
    return ElevatedButton.icon(
      onPressed: () => controller.selectTab(index),
      icon: Icon(icon, size: 18),
      label: Text(label, style: const TextStyle(fontSize: 15)),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? accentColor : Colors.grey.shade200,
        foregroundColor: isSelected ? Colors.white : Colors.black87,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: isSelected ? 5 : 0,
      ),
    );
  }

  Widget _buildAnimatedDetailsList() {
    return Obx(() {
      final isInternal = controller.selectedTabIndex.value == 0;
      final details = isInternal ? internalDetails : externalDetails;

      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (child, animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.3, 0),
              end: Offset.zero,
            ).animate(animation),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        child: ListView.builder(
          key: ValueKey(controller.selectedTabIndex.value),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: details.length,
          itemBuilder: (_, i) {
            return TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: 1),
              duration: Duration(milliseconds: 300 + i * 100),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, (1 - value) * 20),
                    child: child,
                  ),
                );
              },
              child: Card(
                elevation: 6,
                shadowColor: accentColor.withOpacity(0.3),
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: ListTile(
                  leading: Icon(Icons.check_circle_outline, color: accentColor),
                  title: Text(
                    details[i],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildBottomButtons() {

    final isApproved = projectStatus == 'approved';

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              icon: Icons.timeline,
              label: 'عرض المراحل',
              onPressed: () {
                Get.to(()=>ProjectTimelinePage(projectId:1, ));
              },
            ),
          ),
          if (isApproved) ...[
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: Icons.upload_file,
                label: 'إرسال الوثائق',
                onPressed: () {Get.to(()=>OwnershipDocumentsView(projectId: 1, ));},
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label, style: const TextStyle(fontSize: 16)),
      style: ElevatedButton.styleFrom(
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 6,
        shadowColor: Colors.black.withOpacity(0.3),
      ),
    );
  }
}
