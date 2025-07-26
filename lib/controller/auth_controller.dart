import 'package:architrack/view/HomePage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';


class AuthController extends GetxController with GetSingleTickerProviderStateMixin {
  final ApiService apiService;
  AuthController(this.apiService);

  late TabController tabController;
  var selectedTabIndex = 1.obs;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this, initialIndex: 1);
    tabController.addListener(() {
      selectedTabIndex.value = tabController.index;
    });
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  bool _validatePassword(String password) {
    final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$');
    return regex.hasMatch(password);
  }

  Future<void> registerUser() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      Get.snackbar('Error', 'All fields are required');
      return;
    }

    if (!_validatePassword(password)) {
      Get.snackbar('Error', 'Password must be at least 6 characters and include letters and numbers');
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    isLoading.value = true;

    try {
      final response = await apiService.post(
        '/auth/register',
        {
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': confirmPassword,
        },
        authRequired: false,
      );

      print('🔁 Registration Response: $response');

      if (response.containsKey('data') && response['data'].containsKey('token')) {
        final token = response['data']['token'];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token); 
        apiService.setToken(token);

        Get.snackbar('Success', 'Registered successfully');
        // Get.offAll(() => BuildingTypeSelectionPage());
      } else {
        Get.snackbar('Error', 'Registration failed');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
      print('❌ Registration Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Email and password required');
      return;
    }

    isLoading.value = true;

    try {
      final response = await apiService.post(
        '/auth/login',
        {
          'email': email,
          'password': password,
        },
        authRequired: false,
      );

      print('🔁 Login Response: $response');

      if (response.containsKey('data') && response['data'].containsKey('token')) {
        final token = response['data']['token'];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token); 
        apiService.setToken(token);

        Get.snackbar('Success', 'Login successful');
        Get.offAll(() => HomePage());
      } else {
        Get.snackbar('Error', 'Login failed');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
      print('❌ Login Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
