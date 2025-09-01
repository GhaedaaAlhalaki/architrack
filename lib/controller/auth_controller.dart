import 'package:architrack/view/HomePage.dart';
import 'package:architrack/view/stripe.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'dart:convert';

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

    // استماع لتحديث FCM token
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
      print('FCM Token refreshed: $newToken');
      final prefs = await SharedPreferences.getInstance();
      final savedToken = prefs.getString('auth_token');
      if (savedToken != null) {
        await sendDeviceInfo(savedToken, newToken);
      }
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

  Future<void> sendDeviceInfo(String userToken, [String? customFcmToken]) async {
    try {
      final fcmToken = customFcmToken ?? await FirebaseMessaging.instance.getToken();

      if (fcmToken == null) {
        print('FCM token is null');
        return;
      }

      final response = await apiService.post(
        '/save-device-info',
        {
          'fcm_token': fcmToken,
        },
        authRequired: true,
      );

      print('FCM token sent successfully: $response');
    } catch (e) {
      print('Error sending FCM token: $e');
    }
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

      if (response.containsKey('data') && response['data'].containsKey('token')) {
        final token = response['data']['token'];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', token);
        apiService.setToken(token);

        await sendDeviceInfo(token);

        Get.snackbar('Success', 'Registered successfully');
      } else {
        Get.snackbar('Error', 'Registration failed');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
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

      if (response.containsKey('data') && response['data'].containsKey('token')) {
        final token = response['data']['token'];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', token);
        apiService.setToken(token);

        await sendDeviceInfo(token);

        Get.snackbar('Success', 'Login successful');
       Get.offAll(() => HomePage());
       //Get.offAll(() => StripePaymentButton());
      } else {
        Get.snackbar('Error', 'Login failed');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
