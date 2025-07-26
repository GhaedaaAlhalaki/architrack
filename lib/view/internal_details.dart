// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controller/controller_Pricedatelisbuild.dart';
// import 'price_screen.dart';

// class InternalSpecsPage extends StatelessWidget {
//   final SummaryController controller = Get.find();

//   final _formKey = GlobalKey<FormState>();
//   final Map<String, TextEditingController> textControllers = {
//     'عدد غرف النوم': TextEditingController(),
//     'عدد دورات المياه': TextEditingController(),
//     'عدد الصالات': TextEditingController(),
//     'عدد المطابخ': TextEditingController(),
//   };

//   final Map<String, String> finishingOptions = {
//     'نوع الأرضيات': 'رخام',
//     'نوع الجدران': 'دهان',
//     'نوع الأسقف': 'جبس',
//   };

//   final Map<String, bool> systems = {
//     'نظام تكييف': false,
//     'نظام إنارة': false,
//     'نظام تدفئة': false,
//   };

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: Text('المواصفات الداخلية'),
//         centerTitle: true,
//         backgroundColor: Colors.amber[600],
//         foregroundColor: Colors.white,
//       ),
//       body: Form(
//         key: _formKey,
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             children: [
//               _animatedCard(
//                 index: 0,
//                 child: _buildCardWithTitle(
//                   title: 'المواصفات الأساسية',
//                   child: Column(
//                     children: textControllers.entries.map((entry) {
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 12),
//                         child: TextFormField(
//                           controller: entry.value,
//                           decoration: InputDecoration(
//                             labelText: entry.key,
//                             border: OutlineInputBorder(),
//                           ),
//                           keyboardType: TextInputType.number,
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ),
//               _animatedCard(
//                 index: 1,
//                 child: _buildCardWithTitle(
//                   title: 'التشطيبات الداخلية',
//                   child: Column(
//                     children: finishingOptions.entries.map((entry) {
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 12),
//                         child: DropdownButtonFormField<String>(
//                           decoration: InputDecoration(
//                             labelText: entry.key,
//                             border: OutlineInputBorder(),
//                           ),
//                           value: entry.value,
//                           iconEnabledColor: Colors.amber[600],
//                           onChanged: (val) {
//                             if (val != null) finishingOptions[entry.key] = val;
//                           },
//                           items: ['رخام', 'سيراميك', 'باركيه', 'دهان', 'ورق جدران', 'جبس']
//                               .map((item) => DropdownMenuItem(
//                                     value: item,
//                                     child: Text(item),
//                                   ))
//                               .toList(),
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ),
//               _animatedCard(
//                 index: 2,
//                 child: _buildCardWithTitle(
//                   title: 'الأنظمة الذكية',
//                   child: Column(
//                     children: systems.entries.map((entry) {
//                       return SwitchListTile(
//                         title: Text(entry.key),
//                         activeColor: Colors.amber[600],
//                         value: entry.value,
//                         onChanged: (val) {
//                           systems[entry.key] = val;
//                         },
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 20),
//               TweenAnimationBuilder(
//                 tween: Tween<double>(begin: 0.8, end: 1.0),
//                 duration: Duration(milliseconds: 500),
//                 curve: Curves.easeOutBack,
//                 builder: (context, value, child) {
//                   return Transform.scale(
//                     scale: value,
//                     child: child,
//                   );
//                 },
//                 child: ElevatedButton.icon(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.amber[600],
//                     foregroundColor: Colors.white,
//                     minimumSize: Size(double.infinity, 50),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     elevation: 6,
//                   ),
//                   onPressed: () {
//                     Map<String, String> allSpecs = {};

//                     // تجميع المواصفات
//                     textControllers.forEach((key, controller) {
//                       allSpecs[key] = controller.text;
//                     });
//                     allSpecs.addAll(finishingOptions);
//                     systems.forEach((key, val) {
//                       allSpecs[key] = val ? "نعم" : "لا";
//                     });

//                     controller.updateInternalSpecs(allSpecs);

//                     // الانتقال إلى صفحة السعر
//                     Get.to(() => FinalSummaryView());
//                   },
//                   icon: Icon(Icons.check),
//                   label: Text('تم حفظ التفاصيل'),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildCardWithTitle({required String title, required Widget child}) {
//     return Card(
//       color: Colors.white,
//       margin: EdgeInsets.only(bottom: 16),
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             Divider(),
//             child,
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _animatedCard({required Widget child, required int index}) {
//     return TweenAnimationBuilder<Offset>(
//       tween: Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero),
//       duration: Duration(milliseconds: 400 + index * 150),
//       curve: Curves.easeOut,
//       builder: (context, offset, childWidget) {
//         return Transform.translate(
//           offset: offset * 100,
//           child: Opacity(
//             opacity: 1 - offset.dy,
//             child: childWidget,
//           ),
//         );
//       },
//       child: child,
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled17/controller/controller_Pricedatelisbuild.dart';
import 'package:untitled17/screen/price_screen.dart';
import '../controller/internal_specs_controller.dart';


class InternalSpecsPage extends StatelessWidget {
  final controller = Get.put(InternalSpecsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('المواصفات الداخلية'),
        centerTitle: true,
        backgroundColor: Colors.amber[600],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _animatedCard(
              index: 0,
              child: _buildCardWithTap(
                title: 'المواصفات الأساسية',
                child: Column(
                  children: [
                    _buildTextField(controller.bedrooms, 'عدد غرف النوم', Icons.bed),
                    SizedBox(height: 12),
                    _buildTextField(controller.bathrooms, 'عدد دورات المياه', Icons.bathtub),
                    SizedBox(height: 12),
                    _buildTextField(controller.halls, 'عدد الصالات', Icons.weekend),
                    SizedBox(height: 12),
                    _buildTextField(controller.kitchens, 'عدد المطابخ', Icons.kitchen),
                  ],
                ),
              ),
            ),
            _animatedCard(
              index: 1,
              child: _buildCardWithTap(
                title: 'التشطيبات الداخلية',
                child: Obx(() => Column(
                  children: [
                    _buildDropdown(controller.flooringOptions, controller.selectedFlooring, 'نوع الأرضيات'),
                    SizedBox(height: 12),
                    _buildDropdown(controller.wallOptions, controller.selectedWall, 'نوع الجدران'),
                    SizedBox(height: 12),
                    _buildDropdown(controller.ceilingOptions, controller.selectedCeiling, 'نوع الأسقف'),
                  ],
                )),
              ),
            ),
            _animatedCard(
              index: 2,
              child: _buildCardWithTap(
                title: 'الأنظمة الذكية',
                child: Obx(() => Column(
                  children: controller.smartSystems.entries.map((entry) {
                    final label = entry.key;
                    final value = entry.value;
                    final icon = controller.smartSystemIcons[label];
                    return Obx(() => AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          decoration: BoxDecoration(
                            color: value.value ? Colors.amber[200] : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          margin: EdgeInsets.symmetric(vertical: 4),
                          child: SwitchListTile(
                            value: value.value,
                            onChanged: (val) => value.value = val,
                            activeColor: Colors.amber[600],
                            title: Row(
                              children: [
                                Icon(icon, color: Colors.black),
                                SizedBox(width: 8),
                                Text(label),
                              ],
                            ),
                          ),
                        ));
                  }).toList(),
                )),
              ),
            ),
            SizedBox(height: 20),
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 0.8, end: 1.0),
              duration: Duration(milliseconds: 500),
              curve: Curves.easeOutBack,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber[600],
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 6,
                ),
                onPressed: () {
                  final summaryController = Get.find<SummaryController>();
                  summaryController.updateInternalSpecs(controller.collectInternalSpecs());
                  Get.to(() => FinalSummaryView());
                },
                icon: Icon(Icons.save),
                label: Text('تم حفظ التفاصيل'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardWithTap({required String title, required Widget child}) {
    final tapped = false.obs;
    return Obx(() => GestureDetector(
          onTapDown: (_) => tapped.value = true,
          onTapUp: (_) => tapped.value = false,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 150),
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
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Divider(),
          child,
        ]),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
        prefixIcon: Icon(icon, color: Colors.black),
      ),
    );
  }

  Widget _buildDropdown(RxList<String> items, RxnString selected, String label) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
      value: selected.value,
      iconEnabledColor: Colors.amber[600],
      onChanged: (val) => selected.value = val,
      items: items.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item),
        );
      }).toList(),
    );
  }

  Widget _animatedCard({required Widget child, required int index}) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero),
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
