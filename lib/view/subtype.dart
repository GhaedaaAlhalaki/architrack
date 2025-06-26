import 'package:architrack/view/building_screen.dart';
import 'package:architrack/view/external_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:architrack/controller/subtype_controller.dart';

class BuildingSubtypePage extends StatelessWidget {
  final controller = Get.put(BuildingSubtypeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Obx(() => Text('أنواع البناء ${controller.selectedType}')),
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
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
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
                  crossAxisCount: 2, // كاردين بالعرض (مربعة تقريباً)
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.85, // نسبة العرض إلى الطول مناسبة للمربع
                ),
itemBuilder: (context, index) {
  final subtype = controller.filteredSubtypes[index];
  return InkWell(
    onTap: () {
      // الانتقال إلى واجهة المواصفات – استبدل "SpecificationPage" باسم الصفحة الحقيقي
      Get.to(() => ExternalDetails());
    },
    borderRadius: BorderRadius.circular(18),
    child: Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [const Color.fromRGBO(255, 179, 0, 1), const Color.fromRGBO(255, 179, 0, 1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            ClipPath(
              clipper: BottomCurveClipper(),
              child: Image.asset(
                subtype.imagePath,
                width: double.infinity,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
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

/// كليبر لعمل انحناء انسيابي من الأسفل للصورة
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 30);
    path.quadraticBezierTo(
      size.width / 90,
      size.height,
      size.width,
      size.height - 5,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
