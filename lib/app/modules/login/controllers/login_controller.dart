import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  //TODO: Implement LoginController
  var isObscure = true.obs;
  var isLoading = false.obs;
  var token = ''.obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  // Fungsi Login
  Future<void> login() async {
    try {
      isLoading.value = true;
      String username = emailController.text;
      String password = passwordController.text;

      if (username == "157" && password == "157") {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('username', username);
        FocusManager.instance.primaryFocus?.unfocus();
        Get.snackbar(
          "Sukses",
          "Login Berhasil",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.primaryColorLight,
        );

        Get.offAllNamed(Routes.HOME_PAGE);
      } else {
        Get.snackbar(
          "Error",
          "Login Gagal. Cek email/password.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
        );
      }
    } catch (e) {
      Get.snackbar("Error", "Masalah koneksi: $e");
      print(e);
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
