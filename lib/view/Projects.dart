import 'package:architrack/view/projectstatus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controller/ProjectsController.dart';


class ProjectsPage extends StatelessWidget {
  final ProjectsController controller = Get.put(ProjectsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildCustomAppBar(),
      body: Column(
        children: [
          _buildFilterAndSearch(),
          const SizedBox(height: 10),
          Expanded(
            child: Obx(() {
              final filtered = controller.filteredProjects;
              if (filtered.isEmpty) {
                return const Center(child: Text('لا توجد مشاريع مطابقة.'));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  return _buildProjectCard(filtered[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildCustomAppBar() {
    return AppBar(
      elevation: 4,
      backgroundColor: Colors.amber[600],
      title: const Text(
        '📁 مشاريعي',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
      ),
      centerTitle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(20),
        ),
      ),
    );
  }

  Widget _buildFilterAndSearch() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Obx(() => DropdownButtonFormField<String>(
                  value: controller.filter.value,
                  items: const [
                    DropdownMenuItem(value: 'الكل', child: Text('الكل')),
                    DropdownMenuItem(value: 'منتهية', child: Text('منتهية')),
                    DropdownMenuItem(value: 'غير منتهية', child: Text('غير منتهية')),
                  ],
                  onChanged: (val) {
                    if (val != null) controller.updateFilter(val);
                  },
                  decoration: InputDecoration(
                    labelText: 'فلترة',
                    filled: true,
                    fillColor: Colors.amber.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                )),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: TextField(
              onChanged: controller.updateSearch,
              decoration: InputDecoration(
                hintText: '🔍 ابحث عن مشروع...',
                filled: true,
                fillColor: Colors.amber.shade50,
                contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(Project project) {
    final gradientStart = Colors.amber.shade200;
    final gradientEnd = Colors.amber.shade600;

    return InkWell(
      onTap: () {
        Get.to(() => ProjectTimelinePage());
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [gradientStart, gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.amber.shade400.withOpacity(0.6),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    project.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                ),
                Icon(
                  project.isFinished ? Icons.check_circle : Icons.hourglass_bottom,
                  color: project.isFinished ? Colors.green.shade300 : Colors.amber.shade600,
                  size: 28,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              project.description,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.brown,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: project.progress / 100,
                minHeight: 10,
                backgroundColor: Colors.amber.shade100,
                valueColor: AlwaysStoppedAnimation<Color>(
                  project.isFinished ? Colors.green.shade700 : Colors.amber.shade600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'بداية: ${DateFormat('dd MMM yyyy').format(project.startDate)}',
                  style: const TextStyle(color: Colors.brown, fontWeight: FontWeight.w500),
                ),
                Text(
                  project.endDate != null
                      ? 'انتهاء: ${DateFormat('dd MMM yyyy').format(project.endDate!)}'
                      : 'انتهاء متوقع',
                  style: const TextStyle(color: Colors.brown, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
