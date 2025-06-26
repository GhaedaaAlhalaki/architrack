import 'package:architrack/controller/controller_build2.dart';
import 'package:architrack/view/price_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class NonResidentialDetailsView extends StatelessWidget {
  final controller = Get.put(NonResidentialDetailsController());

  final Color primaryColor = const Color(0xFFFFC107);
  final Color secondaryTextColor = const Color.fromARGB(255, 126, 125, 125);
  final Color backgroundColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('تفاصيل الداخلية للبناء غير السكني'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.black,
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            _buildSectionCard([
              _buildDropdown(),
              const SizedBox(height: 10),
              _buildCustomHeightInput(),
            ]),
            const SizedBox(height: 20),
            _buildSectionCard([
              _sectionTitle('عدد الغرف'),
              _buildRoomCounters(),
            ]),
            const SizedBox(height: 20),
            _buildSectionCard([
              _sectionTitle('الإضافات الداخلية'),
              _buildCheckboxes(['غرفة للموظفين']),
            ]),
            const SizedBox(height: 20),
            _buildSectionCard([
              _sectionTitle('الإضافات الخاصة'),
              _buildCustomAdditionInput(),
            ]),
            const SizedBox(height: 20),
            _buildSectionCard([
              _sectionTitle('الأنظمة الذكية'),
              _buildCheckboxes(['كاميرات مراقبة', 'نظام صوتي داخلي', 'تدفئة']),
            ]),
            const SizedBox(height: 30),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Obx(() {
      return DropdownButtonFormField<String>(
        value: controller.ceilingHeightType.value,
        decoration: const InputDecoration(
          labelText: 'نوع ارتفاع السقف',
          border: OutlineInputBorder(),
        ),
        items: ['عادي', 'مرتفع', 'مخصص'].map((type) {
          return DropdownMenuItem(value: type, child: Text(type));
        }).toList(),
        onChanged: (val) => controller.ceilingHeightType.value = val!,
      );
    });
  }

  Widget _buildCustomHeightInput() {
    return Obx(() {
      if (controller.ceilingHeightType.value != 'مخصص') return const SizedBox();
      return TextField(
        decoration: const InputDecoration(
          hintText: 'أدخل الارتفاع بالمتر',
          border: OutlineInputBorder(),
        ),
        keyboardType: TextInputType.number,
        onChanged: (val) => controller.customHeight.value = val,
      );
    });
  }

  Widget _buildRoomCounters() {
    return Obx(() {
      return Column(
        children: controller.roomCounts.keys.map((key) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                _circleIcon(Icons.remove, () => controller.decrement(key)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '${controller.roomCounts[key]!.value}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                _circleIcon(Icons.add, () => controller.increment(key)),
                const SizedBox(width: 20),
                Text(key, style: TextStyle(color: secondaryTextColor)),
              ],
            ),
          );
        }).toList(),
      );
    });
  }

  Widget _buildCheckboxes(List<String> items) {
    return Obx(() {
      return Column(
        children: items.map((key) {
          return CheckboxListTile(
            title: Text(key),
            value: controller.selectedFeatures[key]?.value ?? false,
            onChanged: (_) => controller.toggleFeature(key),
            activeColor: primaryColor,
            controlAffinity: ListTileControlAffinity.leading,
          );
        }).toList(),
      );
    });
  }

  Widget _buildCustomAdditionInput() {
    return TextField(
      decoration: const InputDecoration(
        hintText: 'أدخل الإضافات الخاصة (مثلاً: غرفة اجتماعات)',
        border: OutlineInputBorder(),
      ),
      onChanged: (val) => controller.customAdditions.value = val,
    );
  }

  Widget _buildSectionCard(List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(children: children),
      ),
    );
  }

  Widget _circleIcon(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: CircleAvatar(
        radius: 18,
        backgroundColor: primaryColor,
        child: Icon(icon, color: Colors.black, size: 20),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: primaryColor,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton.icon(
      onPressed: () {
        // عملية الحفظ
        Get.to(FinalSummaryView());
        Get.snackbar("تم", "تم حفظ بيانات البناء غير السكني");
      },
      icon: const Icon(Icons.save),
      label: const Text('حفظ التفاصيل'),
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
   
