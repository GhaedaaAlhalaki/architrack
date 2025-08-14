import 'package:architrack/view/projectstatus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/DetiailsShow_controller.dart';
import 'ownership_documents.dart';

class DetailsScreen extends StatelessWidget {
  final String projectStatus;
  final int projectId;

  DetailsScreen({
    super.key,
    required this.projectStatus,
    required this.projectId,
  }) {
    // استدعاء دالة جلب البيانات عند إنشاء الواجهة
    controller.fetchProjectDetails(projectId);
  }


  final controller = Get.put(DetailsController());
  final Color accentColor = Colors.amber[600]!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.amber.shade600, Colors.amber.shade400],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'تفاصيل المشروع',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Obx(
            () {
          // يمكنك إضافة مؤشر تحميل هنا بينما يتم جلب البيانات
          if (controller.projectName.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              _buildProjectHeader(),
              const SizedBox(height: 16),
              _buildTabSelector(),
              const SizedBox(height: 16),
              Expanded(child: _buildAnimatedDetailsList()),
              _buildBottomButtons(),
            ],
          );
        },
      ),
    );
  }
  // -------------------------
  // رأس الصفحة مع البطاقات
  // -------------------------
  Widget _buildProjectHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Text(
            controller.projectName.value, // استخدام قيمة من الكنترولر
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Expanded(
                child: _infoCard(Icons.attach_money, 'السعر', controller.projectPrice.value),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _infoCard(Icons.calendar_today, 'البداية', controller.projectStartDate.value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Expanded(
                child: _infoCard(Icons.calendar_month, 'النهاية', controller.projectEndDate.value),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statusCard(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoCard(IconData icon, String label, String value) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, val, child) {
        return Opacity(
          opacity: val,
          child: Transform.scale(
            scale: val,
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade50, Colors.amber.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.amber.shade200.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.amber.shade600.withOpacity(0.8),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          fontSize: 14, color: Colors.grey.shade700)),
                  Text(value,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusCard() {
    final statusText = controller.projectStatus.value == 'approved' ? 'مقبول' : 'قيد الانتظار';
    final statusColor = controller.projectStatus.value == 'approved' ? Colors.green : Colors.orange;

    // ... نفس الكود السابق مع تغيير استخدام المتغيرات
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, val, child) {
        return Opacity(
          opacity: val,
          child: Transform.scale(
            scale: val,
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [statusColor.withOpacity(0.1), statusColor.withOpacity(0.2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: statusColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: statusColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.flag, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                statusText,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: statusColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  // -------------------------
  // تبويب التفاصيل الداخلية والخارجية
  // -------------------------
  Widget _buildTabSelector() {
    return Obx(() {
      final index = controller.selectedTabIndex.value;
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildTabButton('تفاصيل داخلية', Icons.home, 0,
              isSelected: index == 0),
          const SizedBox(width: 12),
          _buildTabButton('تفاصيل خارجية', Icons.park, 1,
              isSelected: index == 1),
        ],
      );
    });
  }

  Widget _buildTabButton(String label, IconData icon, int index,
      {required bool isSelected}) {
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

  // -------------------------
  // قائمة التفاصيل مع أنيميشن
  // -------------------------
  Widget _buildAnimatedDetailsList() {
    return Obx(() {
      final isInternal = controller.selectedTabIndex.value == 0;
      final details = isInternal ? controller.internalDetails : controller.externalDetails;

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
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                child: ListTile(
                  leading:
                  Icon(Icons.check_circle_outline, color: accentColor),
                  title: Text(
                    details[i],
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }

  // -------------------------
  // الأزرار السفلية
  // -------------------------

  Widget _buildBottomButtons() {
    final isApproved = controller.projectStatus.value == 'approved';

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              icon: Icons.timeline,
              label: 'عرض المراحل',
              onPressed: () {
                Get.to(() => ProjectTimelinePage(projectId: 1),
                  transition: Transition.fade,
                  duration: const Duration(milliseconds: 1000),);
              },
            ),
          ),
          if (isApproved) ...[
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: Icons.upload_file,
                label: 'إرسال الوثائق',
                onPressed: () {
                  Get.to(() => OwnershipDocumentsView(projectId: 1),
                    transition: Transition.fade,
                    duration: const Duration(milliseconds: 1000),);
                },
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
  })  {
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