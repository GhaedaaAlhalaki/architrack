
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/external_controller.dart';


class ExternalSpecsPage extends StatelessWidget {

  final ExternalSpecsController controller = Get.put(ExternalSpecsController());

  ExternalSpecsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('المواصفات الخارجية'),
        centerTitle: true,
        backgroundColor: Colors.amber[600],
        foregroundColor: Colors.white,
      ),
      body: Obx(
            () {

          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.categories.isEmpty) {
            return const Center(child: Text('لا توجد بيانات مواصفات لعرضها.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                ...controller.categories.asMap().entries.map((entry) {
                  int index = entry.key;
                  SpecificationCategory category = entry.value;

                  return _animatedCard(
                    index: index,
                    child: _buildCardWithTap(
                      title: category.nameAr,
                      child: Column(
                        children: category.items.map((item) {

                          if (item.inputType == 'dropdown') {
                            return Column(
                              children: [
                                _buildDynamicDropdown(item),
                                const SizedBox(height: 12),
                              ],
                            );
                          } else if (item.inputType == 'text') {
                            return Column(
                              children: [
                                _buildDynamicTextField(item),
                                const SizedBox(height: 12),
                              ],
                            );
                          } else if (item.inputType == 'checkbox') {
                            return Column(
                              children: [
                                _buildDynamicCheckbox(item),
                                const SizedBox(height: 4),
                              ],
                            );
                          }
                          return const SizedBox.shrink();
                        }).toList(),
                      ),
                    ),
                  );
                }).toList(),

                const SizedBox(height: 20),


                TweenAnimationBuilder(
                  tween: Tween<double>(begin: 0.8, end: 1.0),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutBack,
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: value,
                      child: child,
                    );
                  },
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber[600],
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 6,
                    ),
                    onPressed: () {

                      controller.submitExternalSpecs();


                    },
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('التالي'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCardWithTap({required String title, required Widget child}) {
    final tapped = false.obs;
    return Obx(() => GestureDetector(
      onTapDown: (_) => tapped.value = true,
      onTapUp: (_) => tapped.value = false,
      onTapCancel: () => tapped.value = false,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        transform: tapped.value
            ? Matrix4.translationValues(0, -2, 0)
            : Matrix4.translationValues(0, 0, 0),
        child: _buildCard(title: title, child: child),
      ),
    ));
  }

  Widget _buildCard({required String title, required Widget child}) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            child,
          ],
        ),
      ),
    );
  }


  Widget _buildDynamicDropdown(SpecificationItem item) {

    Rx<ItemData?>? selectedValue = controller.selectedDropdownValues[item.id];

    if (selectedValue == null) {

      return const SizedBox.shrink();
    }

    return Obx(() => DropdownButtonFormField<ItemData>(
      decoration: InputDecoration(
        labelText: item.nameAr,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(item.itemIcon, color: Colors.black),
      ),
      value: selectedValue.value,
      iconEnabledColor: Colors.amber[600],
      onChanged: (val) {
        selectedValue.value = val;
      },
      items: item.options.map((option) {
        return DropdownMenuItem(
          value: option,
          child: Row(
            children: [
              Icon(option.icon, color: Colors.black),
              const SizedBox(width: 8),
              Text(option.label),
            ],
          ),
        );
      }).toList(),

      hint: item.options.isEmpty
          ? const Text('لا توجد خيارات متاحة (من الـ Backend)')
          : null,
      isExpanded: true,
      menuMaxHeight: Get.height * 0.4,
    ));
  }

  Widget _buildDynamicTextField(SpecificationItem item) {
    return TextFormField(
      controller: item.getController(),
      decoration: InputDecoration(
        labelText: item.nameAr,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(item.itemIcon, color: Colors.black),
      ),
      keyboardType: item.nameAr.contains('عدد') ? TextInputType.number : TextInputType.text,
    );
  }

  Widget _buildDynamicCheckbox(SpecificationItem item) {
    return Obx(() {
      bool isOn = item.isChecked.value;
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isOn ? Colors.amber[200] : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: SwitchListTile(
          title: Row(
            children: [
              Icon(item.itemIcon, color: Colors.black),
              const SizedBox(width: 8),
              Text(item.nameAr),
            ],
          ),
          activeColor: Colors.amber[600],
          value: isOn,
          onChanged: (val) => item.isChecked.value = val,
        ),
      );
    });
  }

  Widget _animatedCard({required Widget child, required int index}) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero),
      duration: Duration(milliseconds: 400 + index * 150),
      curve: Curves.easeOut,
      builder: (context, offset, childWidget) {
        return Transform.translate(
          offset: offset * 100,
          child: Opacity(
            opacity: 1 - offset.dy,
            child: childWidget,
          ),
        );
      },
      child: child,
    );
  }
}