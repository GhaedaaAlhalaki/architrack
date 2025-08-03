import 'package:architrack/view/FurnitureCompany.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:architrack/controller/projectstatus_controller.dart';
import 'package:architrack/view/sendmodification.dart';

import 'package:architrack/widget/buttom.dart';

class ProjectTimelinePage extends StatelessWidget {
  final String projectName;
  const ProjectTimelinePage({Key? key, required this.projectName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProjectStatusController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('الخط الزمني للمشروع'),
        backgroundColor: Colors.amber[600],
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: controller.phases.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          return Obx(() {
            final phase = controller.phases[index];
            final isDone = index < controller.currentPhaseIndex.value;
            final isCurrent = index == controller.currentPhaseIndex.value;

            Color iconColor = isDone
                ? const Color(0xFF66BB6A)
                : isCurrent
                    ? Colors.amber[600]!
                    : Colors.grey;

            IconData iconData = isDone
                ? Icons.check_circle
                : isCurrent
                    ? Icons.flag_circle_rounded
                    : Icons.radio_button_unchecked;

            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Icon(
                          iconData,
                          color: iconColor,
                          size: 28,
                        ),
                        if (index != controller.phases.length - 1)
                          Container(
                            width: 2,
                            height: 50,
                            color: Colors.grey[300],
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        color: isCurrent ? Colors.amber[100] : Colors.white,
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.apartment_rounded,
                                      size: 20, color: Colors.grey[800]),
                                  const SizedBox(width: 8),
                                  Text(
                                    phase.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "📌 ${phase.tip}",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[800],
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "📝 ${phase.note}",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[700],
                                ),
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                children: phase.attachments.map((file) {
                                  return Chip(
                                    label: Text(file,
                                        style: const TextStyle(
                                            color: Colors.black)),
                                    backgroundColor: Colors.amber[200],
                                    avatar: const Icon(Icons.attach_file,
                                        size: 18),
                                  );
                                }).toList(),
                              ),
                              if (controller.isAdmin.value && isCurrent)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ButtonWidget(
                                      text: "تشطيب المرحلة",
                                      onTap: () {
                                        if (controller.currentPhaseIndex.value <
                                            controller.phases.length - 1) {
                                          controller.currentPhaseIndex.value++;
                                        } else {
                                          
                                          Get.defaultDialog(
                                            title: "تم إنجاز جميع المراحل!",
                                            middleText:
                                                "هل تود رؤية شركات أثاث مقترحة؟",
                                            textConfirm: "نعم",
                                            textCancel: "لاحقًا",
                                            confirmTextColor: Colors.white,
                                            onConfirm: () {
                                              Get.back();
                                              Get.to(() =>
                                                  FurnitureCompaniesPage());
                                            },
                                            onCancel: () {
                                              Get.back(); 
                                            },
                                          );
                                        }
                                      },
                                      backgroundColor: Colors.amber[600]!,
                                      icon: const Icon(Icons.check,
                                          size: 20, color: Colors.white),
                                    ),
                                    const SizedBox(height: 8),
                                    ButtonWidget(
                                      text: "تعديل",
                                      onTap: () {
                                        Get.to(() => SendModificationPage(
                                              phaseId: index.toString(),
                                              phaseTitle: phase.title,
                                            ));
                                      },
                                      backgroundColor: Colors.grey[700]!,
                                      icon: const Icon(Icons.edit,
                                          size: 20, color: Colors.white),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            );
          });
        },
      ),
    );
  }
}
