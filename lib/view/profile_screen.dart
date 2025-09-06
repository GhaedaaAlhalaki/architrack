import 'dart:io';
import 'package:architrack/controller/controller_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final controller = Get.put(ProfileController());
  final picker = ImagePicker();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final typeCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  void fillFields() {
    nameCtrl.text = controller.name.value;
    emailCtrl.text = controller.email.value;
    phoneCtrl.text = controller.phone.value;
    cityCtrl.text = controller.city.value;
    typeCtrl.text = controller.type.value;
    addressCtrl.text = controller.address.value;
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      controller.setProfileImage(File(pickedFile.path));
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
        fillFields();
        final isEditing = controller.isEditing.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => showImageSourceActionSheet(context),
                child: Obx(() => CircleAvatar(
                      radius: 80,
                      backgroundImage: controller.profileImage.value != null
                          ? FileImage(controller.profileImage.value!)
                          : null,
                      child: controller.profileImage.value == null
                          ? const Icon(Icons.person,
                              size: 80, color: Colors.grey)
                          : null,
                    )),
              ),
              const SizedBox(height: 12),
              isEditing
                  ? TextField(
                      controller: nameCtrl,
                      decoration: const InputDecoration(labelText: "الاسم"),
                    )
                  : Text(controller.name.value,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              isEditing
                  ? TextField(
                      controller: emailCtrl,
                      decoration:
                          const InputDecoration(labelText: "البريد الإلكتروني"),
                    )
                  : Text(controller.email.value,
                      style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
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
              const SizedBox(height: 30),
              isEditing
                  ? Column(
                      children: [
                        TextField(
                            controller: phoneCtrl,
                            decoration:
                                const InputDecoration(labelText: "رقم الجوال")),
                        TextField(
                            controller: cityCtrl,
                            decoration:
                                const InputDecoration(labelText: "المدينة")),
                        TextField(
                            controller: addressCtrl,
                            decoration:
                                const InputDecoration(labelText: "العنوان")),

                      ],
                    )
                  : Column(
                      children: [
                        _InfoRow(
                            icon: Icons.phone,
                            label: "رقم الجوال",
                            value: controller.phone.value),
                        _InfoRow(
                            icon: Icons.home,
                            label: "المدينة",
                            value: controller.city.value),
                        _InfoRow(
                            icon: Icons.location_on,
                            label: "العنوان",
                            value: controller.address.value),

                      ],
                    ),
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
  const _InfoRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Color(0xFFFFC107)),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}
