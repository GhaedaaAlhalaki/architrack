import 'package:architrack/controller/build_typecontroller.dart';
import 'package:architrack/view/subtype.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class BuildingTypeSelectionPage extends StatelessWidget {
  final BuildingTypeController controller = Get.put(BuildingTypeController());

  BuildingTypeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("اختر نوع البناء"),
        centerTitle: true,
        backgroundColor: Colors.amber[600],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.only(top: 40, left: 30, right: 30, bottom: 80),
          child: Center(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      _buildOptionCard(
                        title: 'سكني',
                        imagePath: 'assets/villa.jpeg',
                        icon: Icons.home,
                        onTap: () {
                          controller.selectType(1, 'سكني');
                          controller.sendTypeAndNavigate(() {
                            Get.to(() => SubtypePage(parentId: 1, typeName: 'سكني'));
                          });
                        },
                      ),
                      const SizedBox(height: 40),
                      _buildOptionCard(
                        title: 'غير سكني',
                        imagePath: 'assets/mol.jpg',
                        icon: Icons.business,
                        onTap: () {
                          controller.selectType(2, 'غير سكني');
                          controller.sendTypeAndNavigate(() {
                            Get.to(() => SubtypePage(parentId: 2, typeName: 'غير سكني'),
                              transition: Transition.fade,
                              duration: const Duration(milliseconds: 1000),);
                          });
                        },
                      ),
                    ],
                  ),
                ),
                Lottie.asset(
                  'assets/lottie/Animation - 1747388524593.json',
                  height: 100,
                ),
                const SizedBox(height: 6),
                const Text(
                  "ابدأ باختيار نوع البناء لبدء مشروعك المعماري",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required String title,
    required String imagePath,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isPressed = false;

        return GestureDetector(
          onTapDown: (_) => setState(() => isPressed = true),
          onTapUp: (_) {
            setState(() => isPressed = false);
            onTap();
          },
          onTapCancel: () => setState(() => isPressed = false),
          child: AnimatedScale(
            scale: isPressed ? 0.97 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: Material(
              elevation: isPressed ? 2 : 6,
              borderRadius: BorderRadius.circular(20),
              color: Colors.amber[600],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.asset(
                      imagePath,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icon, color: Colors.white, size: 24),
                        const SizedBox(width: 8),
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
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
    );
  }
}
