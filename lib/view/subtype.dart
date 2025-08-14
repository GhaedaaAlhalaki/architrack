import 'package:architrack/controller/build_typecontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'external_details.dart';

class SubtypePage extends StatelessWidget {
  final int parentId;
  final String typeName;

  SubtypePage({Key? key, required this.parentId, required this.typeName}) : super(key: key);

  final BuildingTypeController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    
    controller.fetchSubtypes(parentId);
    controller.selectedTypeName.value = typeName;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Obx(() => Text('أنواع البناء ${controller.selectedTypeName.value}')),
        centerTitle: true,
        backgroundColor: Colors.amber[600],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: TextField(
              onChanged: controller.filterSubtypes,
              decoration: InputDecoration(
                hintText: 'ابحث عن نوع البناء...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: Obx(
              () => GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredSubtypes.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final subtype = controller.filteredSubtypes[index];
                  return InkWell(
                    onTap: () {
                      Get.to(() => ExternalSpecsPage(),
                        arguments: {
                          'buildingTypeId': subtype.id,
                          'type': 'exterior',
                        },
                        transition: Transition.fade,
                        duration: const Duration(milliseconds: 1000),);
                    },
                    borderRadius: BorderRadius.circular(18),
                    child: Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: LinearGradient(
                            colors: [
                              Colors.amber.shade700,
                              Colors.amber.shade400,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                                child: (subtype.imagePath.isNotEmpty)
                                    ? Image.network(
                                        subtype.imagePath,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Image.asset(
                                            'assets/sala.jpg',
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      )
                                    : Image.asset(
                                        'assets/mol.jpg',
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    subtype.title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    subtype.description,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
