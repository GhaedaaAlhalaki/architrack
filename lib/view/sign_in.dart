import 'package:architrack/view/non_subtype.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:architrack/controller/auth_controller.dart';
import 'package:architrack/widget/buttom.dart';
import 'package:architrack/widget/textfield.dart';


 class SignInPage extends GetView<AuthController> {
  SignInPage({super.key});

  final AuthController authController = Get.find();
  final RxBool isChecked = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 50),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFieldWidget(
                  text: 'Email',
                  controller: authController.emailController,
                ),
                Obx(() => TextFieldWidget(
                      text: 'Password',
                      controller: authController.passwordController,
                      obscureText: !authController.isPasswordVisible.value,
                      icon: IconButton(
                        icon: Icon(
                          authController.isPasswordVisible.value
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.amber.shade600,
                        ),
                        onPressed: () {
                          authController.isPasswordVisible.toggle();
                        },
                      ),
                    )),
                Obx(() => Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16),
                          child: Checkbox(
                            value: isChecked.value,
                            onChanged: (value) => isChecked.value = value!,
                            fillColor:
                                MaterialStateProperty.all(Colors.amber[600]),
                          ),
                        ),
                        const Text('Remember me', style: TextStyle(fontSize: 16)),
                      ],
                    )),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const Text('Forgot password?'),
                      GestureDetector(


                        
                        onTap: () => Get.to(NonBuildingSubtypePage()),
                        child: Text(
                          ' Reset it ',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.amber[600],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(() => Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: authController.isLoading.value
                          ? const CircularProgressIndicator()
                          : ButtonWidget(
                              text: 'Sign in',
                              onTap: authController.loginUser,
                            ),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
