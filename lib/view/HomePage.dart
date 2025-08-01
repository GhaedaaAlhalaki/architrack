import 'package:architrack/view/Projects.dart';
import 'package:architrack/view/building_type.dart';
import 'package:architrack/view/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controller/HomeController.dart';
import 'AfterSales.dart';
import 'Consultation.dart';
import 'FurnitureCompany.dart';
import 'Payments.dart';

class TextFieldWidget extends StatelessWidget {
  final String text;
  final Widget? icon;
  final ValueChanged<String>? onChanged;

  const TextFieldWidget({
    Key? key,
    required this.text,
    this.icon,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        prefixIcon: icon,
        hintText: text,
        hintStyle: TextStyle(color: Colors.grey),
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.yellow, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.yellow.shade700, width: 3),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    final themeAmber = Colors.amber[600]!;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Obx(() {
        if (controller.pageIndex.value == 0) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                AppBar(
                  backgroundColor: themeAmber,
                  elevation: 0,
                  title: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.to(() => ProfilePage());
                        },
                        child: const CircleAvatar(
                          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
                          radius: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Lubaba aldbeis',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.phone),
                        onPressed: () async {
                          final Uri phoneUri = Uri(scheme: 'tel', path: '0962058472');
                          if (await canLaunchUrl(phoneUri)) {
                            await launchUrl(phoneUri);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('تعذر إجراء الاتصال!')),
                            );
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.notifications),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('لديك إشعارات جديدة')),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextFieldWidget(
                    text: 'ابحث عن مشروع',
                    icon: IconButton(
                      icon: Icon(Icons.search, color: themeAmber),
                      onPressed: () {},
                    ),
                    onChanged: (value) => controller.searchQuery.value = value,
                  ),
                ),
                const SizedBox(height: 20),


                SizedBox(
                  height: 220,
                  child: Column(
                    children: [
                      Expanded(
                        child: Obx(() => PageView.builder(
                          itemCount: controller.displayedProjects.length,
                          controller: controller.pageController,
                          onPageChanged: (index) =>
                          controller.currentPage.value = index,
                          itemBuilder: (context, index) {
                            final project = controller.displayedProjects[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.network(
                                      project['image']!,
                                      fit: BoxFit.cover,
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.bottomCenter,
                                          end: Alignment.topCenter,
                                          colors: [
                                            Colors.black.withOpacity(0.7),
                                            Colors.transparent,
                                          ],
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 16,
                                      left: 16,
                                      child: Text(
                                        project['title']!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black54,
                                              offset: Offset(1, 1),
                                              blurRadius: 4,
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        )),
                      ),
                      const SizedBox(height: 8),
                      Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                            controller.displayedProjects.length, (index) {
                          bool isActive = index == controller.currentPage.value;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin:
                            const EdgeInsets.symmetric(horizontal: 4),
                            width: isActive ? 12 : 8,
                            height: isActive ? 12 : 8,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? Colors.amber
                                  : Colors.grey[400],
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      )),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'نماذج جاهزة',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber.shade800),
                  ),
                ),
                const SizedBox(height: 15),

                SizedBox(
                  height: 290,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: controller.sampleModels.length,
                    itemBuilder: (context, index) {
                      final model = controller.sampleModels[index];
                      return Container(
                        width: 180,
                        margin: EdgeInsets.only(
                            right: index == controller.sampleModels.length - 1
                                ? 0
                                : 16),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 6,
                          shadowColor: Colors.amber.withOpacity(0.3),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    model['image']!,
                                    width: double.infinity,
                                    height: 140,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  model['title']!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                              content: Text(
                                                  'تم طلب التصميم: ${model['title']}')));
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.amber.shade600,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                    ),
                                    child: const Text('طلب'),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 30),
                      Text(
                        'ابدأ رحلتك معنا',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber.shade800,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Get.to(ConsultationPage());
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey[300],
                                foregroundColor: Colors.black87,
                                padding:
                                const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text('طلب استشارة'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {

                                Get.to(BuildingTypeSelectionPage());

                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber.shade600,
                                padding:
                                const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text('تقديم طلب بناء'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Obx(() => ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    title: Text(
                      'تحذيرات الزبائن السابقين',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber.shade800,
                      ),
                    ),
                    children: [
                      ...controller.customerWarnings.map((warning) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                            color: Colors.amber.shade50,
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.amber.shade100,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    width: 80,
                                    height: 80,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(30),
                                      child: Image.network(
                                        warning['image']!,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          warning['name']!,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          warning['warning']!,
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),


                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Center(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.add, color: Colors.amber),
                            label: const Text(
                              'إضافة تحذير جديد',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.amber,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Colors.amber.shade700, width: 2),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                              backgroundColor: Colors.amber.shade50,
                              shadowColor: Colors.amber.shade300,
                              elevation: 4,
                            ),
                            onPressed: () {
                              _showAddWarningDialog(Get.context!);
                            },
                          ),
                        ),
                      ),
                    ],
                  )),
                ),
              ],
            ),
          );
        }
        else if (controller.pageIndex.value == 1) {
          return ProjectsPage();
        }
        else if (controller.pageIndex.value == 2) {
          return PaymentsScreen();
        }
        else if (controller.pageIndex.value == 3) {
          return FurnitureCompaniesPage();
        }
        else {
          return Center(
            child: Text(
              'صفحة غير معروفة',
              style: TextStyle(fontSize: 24),
            ),
          );
        }
      }),
      bottomNavigationBar: Obx(() => CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: themeAmber,
        buttonBackgroundColor: themeAmber,
        height: 55,
        animationDuration: const Duration(milliseconds: 300),
        index: controller.pageIndex.value,
        onTap: (index) => controller.pageIndex.value = index,
        items: const [
          Icon(Icons.home_outlined, size: 30, color: Colors.white),
          Icon(Icons.menu_book_outlined, size: 30, color: Colors.white),
          Icon(Icons.attach_money, size: 30, color: Colors.white),
          Icon(Icons.settings_outlined, size: 30, color: Colors.white),
        ],
      )),
    );
  }
}
void _showAddWarningDialog(BuildContext context) {
  final controller = Get.find<HomeController>();
  final warningController = TextEditingController();

  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        title: const Text('إضافة تحذير'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: warningController,
                decoration: const InputDecoration(labelText: 'التحذير'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text('إلغاء'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          ElevatedButton(
            child: const Text('إضافة'),
            onPressed: () {
              final warning = warningController.text.trim();

              if (warning.isNotEmpty) {
                controller.addWarning(warning);
                Navigator.of(context).pop();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('يرجى كتابة التحذير')),
                );
              }
            },
          ),
        ],
      );
    },
  );
}