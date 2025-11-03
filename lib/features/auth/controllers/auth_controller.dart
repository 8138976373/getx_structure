import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/network/custom_dio_exception.dart';
import '../../../core/network/dio_service.dart';

class AuthController extends GetxController {
  final DioService _dioService = DioService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter email and password',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading.value = true;

    try {
      final response = await _dioService.request(
        '/login', // replace with your API endpoint
        method: Method.post,
        body: {
          "email": emailController.text,
          "password": passwordController.text,
        },
      );

      if (response?.statusCode == 200) {
        Get.snackbar('Success', 'Login successful!',
            snackPosition: SnackPosition.BOTTOM);
        // Navigate to dashboard
        // Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar('Login Failed', 'Invalid credentials',
            snackPosition: SnackPosition.BOTTOM);
      }
    } on CustomDioException catch (e) {
      Get.snackbar('Error', e.message, snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
