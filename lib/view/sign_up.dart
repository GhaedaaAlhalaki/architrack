import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:architrack/controller/auth_controller.dart';
import 'package:architrack/widget/buttom.dart';
import 'package:architrack/widget/textfield.dart';
import 'package:architrack/view/sign_in.dart';


class SignUpPage extends GetView<AuthController> {
  SignUpPage({super.key});

  final AuthController authController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFieldWidget(
                  text: 'Full Name', controller: authController.nameController),
              TextFieldWidget(
                  text: 'Email', controller: authController.emailController),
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
                      onPressed: authController.isPasswordVisible.toggle,
                    ),
                  )),
              Obx(() => TextFieldWidget(
                    text: 'Confirm Password',
                    controller: authController.confirmPasswordController,
                    obscureText: !authController.isConfirmPasswordVisible.value,
                    icon: IconButton(
                      icon: Icon(
                        authController.isConfirmPasswordVisible.value
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.amber.shade600,
                      ),
                      onPressed: authController.isConfirmPasswordVisible.toggle,
                    ),
                  )),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Obx(() => authController.isLoading.value
                    ? const CircularProgressIndicator()
                    : ButtonWidget(
                        text: 'Sign up',
                        onTap: authController.registerUser,
                      )),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: _buildDividerWithText('OR'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircleAvatar(backgroundImage: AssetImage('assets/images.png')),
                    SizedBox(width: 8),
                    CircleAvatar(
                        backgroundImage: AssetImage('assets/google-plus-940316_1280.webp')),
                    SizedBox(width: 8),
                    CircleAvatar(backgroundImage: AssetImage('assets/images.jpeg')),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account?'),
                  GestureDetector(
                    onTap: () => Get.to(() => SignInPage()),
                    child: Text(
                      ' Sign in ',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.amber[600],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDividerWithText(String text) {
    return Row(
      children: <Widget>[
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(text),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
