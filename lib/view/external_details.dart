
import 'package:architrack/view/building_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/external_controller.dart';

class ExternalDetails extends StatefulWidget {
  const ExternalDetails({super.key});

  @override
  State<ExternalDetails> createState() => _ExternalDetailsState();
}

class _ExternalDetailsState extends State<ExternalDetails>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 700));
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProjectController());

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        backgroundColor: Color(0xFFFFFDE7), // خلفية صفراء فاتحة جدًا
        appBar: AppBar(
          backgroundColor: Colors.yellow.shade800,
          title: const Text("إدخال مواصفات البناء"),
        ),
        body: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
              _sectionCard(
              title: "معلومات عامة",
              icon: Icons.info_outline,
              children: [
                _textField("عدد الأدوار", controller.floors),
                const SizedBox(height: 10),
                _textField("مساحة البناء", controller.buildingArea),
                const SizedBox(height: 10),
                Obx(() => DropdownButtonFormField<String>(
                  decoration:
                  const InputDecoration(labelText: "نوع الواجهة"),
                  value: controller.elevationType.value,
                  items: ['كلاسيك', 'مودرن']
                      .map((e) =>
                      DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) =>
                  controller.elevationType.value = val!,
                )),
              ],
            ),
            const SizedBox(height: 12),
                _sectionCard(
                  title: "السور والبوابة",
                  icon: Icons.door_front_door,
                  children: [
                    Obx(() => SwitchListTile(
                      value: controller.hasFence.value,
                      onChanged: (val) => controller.hasFence.value = val,
                      title: const Text("وجود سور"),
                      secondary: const Icon(Icons.wallpaper),
                      activeColor: Colors.yellow.shade800, // لون الزر الفعّال
                      thumbColor: MaterialStateProperty.all(Colors.yellow.shade800),
                    )),
                    const SizedBox(height: 10),
                    Obx(() => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SwitchListTile(
                          value: controller.hasGate.value,
                          onChanged: (val) => controller.hasGate.value = val,
                          title: const Text("وجود بوابة"),
                          secondary: const Icon(Icons.gite),
                          activeColor: Colors.yellow.shade800, // لون الزر الفعّال
                          thumbColor: MaterialStateProperty.all(Colors.yellow.shade800),
                        ),
                  AnimatedSwitcher(


                      duration: const Duration(milliseconds: 300),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: child,
                    );
                  },
                  child: controller.hasGate.value
                      ?DropdownButtonFormField<String>(
                    dropdownColor: Colors.yellow.shade100,
                    iconEnabledColor: Colors.yellow.shade800,
                    decoration: const InputDecoration(labelText: "اتجاه البوابة"),
                    value: controller.gateDirection.value,
                    items: ['أمامية', 'جانبية', 'خلفية']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) => controller.gateDirection.value = val!,
                  )
                      : const SizedBox.shrink(),
                )
              ],
            )),
        ],
      ),
                const SizedBox(height: 12),
                _sectionCard(
                  title: "الملحقات الخارجية",
                  icon: Icons.add_home_work,
                  children: [
                    _checkbox("مستودع", controller.hasStore, Icons.warehouse),
                    _checkbox("موقف سيارات داخلي", controller.hasIndoorParking, Icons.garage),
                    _checkbox("موقف سيارات خارجي", controller.hasOutdoorParking, Icons.directions_car),
                    _checkbox("مجلس رجال خارجي", controller.hasMenMajlis, Icons.meeting_room),
                  ],
                ),
      const SizedBox(height: 12),
      _sectionCard(
        title: "الخدمات الخارجية",
        icon: Icons.nature,
        children: [
          Obx(() => SwitchListTile(
            activeColor: Colors.yellow.shade800, // لون الزر الفعّال
            thumbColor: MaterialStateProperty.all(Colors.yellow.shade800),
            value: controller.hasPool.value,
            onChanged: (val) => controller.hasPool.value = val,
            title: const Text("وجود مسبح"),
            secondary: const Icon(Icons.pool),
          )),
          Obx(() => SwitchListTile(
            activeColor: Colors.yellow.shade800, // لون الزر الفعّال
            thumbColor: MaterialStateProperty.all(Colors.yellow.shade800),
            value: controller.hasGarden.value,
            onChanged: (val) => controller.hasGarden.value = val,
            title: const Text("وجود حديقة"),
            secondary: const Icon(Icons.park),
          )),
        ],
      ),
      const SizedBox(height: 20),
      ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.yellow.shade800,
          minimumSize: const Size(double.infinity, 50),
        ),
        onPressed: () {
          Get.to(ResidentialDetailsView());
        },
        icon: const Icon(Icons.check_circle_outline),
        label: const Text("حفظ والانتقال الى المواصفات الداخلية" ),
      ),
      const SizedBox(height: 20),
      ],
    ),
    ),
    ),
    );
  }

  Widget _textField(String label, RxString controller) {
    return Obx(() => TextFormField(
      initialValue: controller.value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        prefixIcon: const Icon(Icons.edit),
        filled: true,
        fillColor: Colors.white,
      ),
      keyboardType: TextInputType.number,
      onChanged: (val) => controller.value = val,
    ));
  }

  Widget _checkbox(String title, RxBool value, IconData icon) {
    return Obx(() =>CheckboxListTile(
      activeColor: Colors.yellow.shade800,
      value: value.value,
      onChanged: (val) => value.value = val!,
      title: Text(title),
      secondary: Icon(icon),
    )
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),


      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(icon, color: Colors.yellow.shade800),
              const SizedBox(width: 8),
              Text(title,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ]),
            const Divider(),
            ...children
          ],
        ),
      ),
    );
  }
}
