// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:khs/controllers/my_button_controller.dart';
import 'package:khs/pages/menu_page/menu_page.dart';
import 'package:khs/widgets/custom_snackbar.dart';

class SignInController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> signInFromKey = GlobalKey<FormState>();
  var email = '';
  var password = '';

  static SignInController get to => Get.find<SignInController>(); // Add this line

  final MyButtonController myButtonController = MyButtonController();

  void onSignIn() {
    print(
        'EMail: ${emailController.text}\nPassword: ${passwordController.text}');
    accountLogin(emailController.text, passwordController.text);
  }

  void checkSignUp() {
    final isValid = signInFromKey.currentState!.validate();
    if (!isValid) {
      print('The form is not valid');
      return;
    } else {
      print('Form is valid now');
      signInFromKey.currentState!.save();
      onSignIn();
    }
  }

  Future<void> accountLogin(String email, String password) async {
    try {
      myButtonController.isLoading.value = true;
      // Mock login delay
      await Future.delayed(const Duration(seconds: 1));
      myButtonController.isLoading.value = false;
      Get.offAll(const MenuPage());

      CustomSnackBar.show(
        title: 'Login Status',
        message: 'User Logged in Successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      myButtonController.isLoading.value = false;
      print("Error Message: ${e.toString()}");

      CustomSnackBar.show(title: 'Error Message', message: e.toString());
    } finally {
      myButtonController.isLoading.value = false;
    }
  }

  // @override
  // void onClose() {
  //   emailController.dispose();
  //   passwordController.dispose();
  // }
}
