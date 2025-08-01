import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../controller/controller_profile.dart';


class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final controller = Get.put(ProfileController());

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final typeCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  final picker = ImagePicker();

  void fillFields(ProfileController c) {
    nameCtrl.text = c.name.value;
    emailCtrl.text = c.email.value;
    phoneCtrl.text = c.phone.value;
    cityCtrl.text = c.city.value;
    typeCtrl.text = c.type.value;
    addressCtrl.text = c.address.value;
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      controller.profileImage.value = File(pickedFile.path);
    }
  }

  void showImageSourceActionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.photo),
            title: const Text("اختر من المعرض"),
            onTap: () {
              Navigator.pop(context);
              pickImage(ImageSource.gallery);
            },
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text("التقط صورة بالكاميرا"),
            onTap: () {
              Navigator.pop(context);
              pickImage(ImageSource.camera);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الملف الشخصي"),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFC107),
      ),
      body: Obx(() {
        final isEditing = controller.isEditing.value;
        fillFields(controller);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => showImageSourceActionSheet(context),
                child: Obx(() => CircleAvatar(
                  radius: 100,
                  backgroundImage: controller.profileImage.value != null
                      ? FileImage(controller.profileImage.value!)
                      : const AssetImage('assest/img6.jpg') as ImageProvider,
                )),
              ),
              const SizedBox(height: 12),

              isEditing
                  ? TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "الاسم"))
                  : Text(controller.name.value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              isEditing
                  ? TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: "البريد الإلكتروني"))
                  : Text(controller.email.value, style: const TextStyle(color: Colors.grey)),

              const SizedBox(height: 20),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        if (isEditing) {
                          controller.saveProfile(
                            newName: nameCtrl.text,
                            newEmail: emailCtrl.text,
                            newPhone: phoneCtrl.text,
                            newCity: cityCtrl.text,
                            newType: typeCtrl.text,
                            newAddress: addressCtrl.text,
                            newImage: controller.profileImage.value,
                          );
                        } else {
                          controller.toggleEdit();
                        }
                      },
                      icon: Icon(isEditing ? Icons.save : Icons.edit),
                      label: Text(isEditing ? "حفظ" : "تعديل"),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: controller.toggleProjectsVisibility,
                      icon: const Icon(Icons.folder),
                      label: const Text("مشاريعي"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              isEditing
                  ? Column(
                children: [
                  TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: "رقم الجوال")),
                  TextField(controller: cityCtrl, decoration: const InputDecoration(labelText: "المدينة")),
                  TextField(controller: typeCtrl, decoration: const InputDecoration(labelText: "نوع العميل")),
                  TextField(controller: addressCtrl, decoration: const InputDecoration(labelText: "العنوان")),
                ],
              )
                  : Column(
                children: [
                  _InfoRow(icon: Icons.phone, label: "رقم الجوال", value: controller.phone.value),
                  _InfoRow(icon: Icons.home, label: "المدينة", value: controller.city.value),
                  _InfoRow(icon: Icons.category, label: "نوع العميل", value: controller.type.value),
                  _InfoRow(icon: Icons.location_on, label: "العنوان", value: controller.address.value),
                ],
              ),

              const SizedBox(height: 30),

              Obx(() {
                if (!controller.showProjects.value) return SizedBox.shrink();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(thickness: 1),
                    const Text("المشاريع المسلّمة:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    ...controller.deliveredProjects.map((project) => ListTile(
                      leading: const Icon(Icons.check_circle, color: Colors.green),
                      title: Text(project),
                    )),
                    const SizedBox(height: 30),
                  ],
                );
              }),
            ],
          ),
        );
      }),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Color(0xFFFFC107)),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}
