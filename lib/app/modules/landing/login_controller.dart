import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../widgets/bottom_tab_bar.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final isPasswordHidden = true.obs;

  final storage = GetStorage();

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void login() {
    if (formKey.currentState!.validate()) {
      final username = usernameController.text.trim();
      final password = passwordController.text.trim();

      if (username == 'admin' && password == 'admin@1234') {
        storage.write('isLoggedIn', true);
        storage.write('username', username);

        Get.snackbar("Login Successful", "Welcome, $username!");

        Get.offAll(() => const BottomTabBar());
      } else {
        Get.snackbar("Login Failed", "Invalid username or password");
      }
    }
  }

  void logout() {
    storage.erase();
    Get.offAllNamed('/login');
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
