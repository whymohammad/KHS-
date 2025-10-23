// ignore_for_file: avoid_print, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:khs/controllers/my_button_controller.dart';
import 'package:khs/pages/menu_page/menu_page.dart';
import 'package:khs/widgets/custom_snackbar.dart';

class SignUpController extends GetxController {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  RxBool isDone = false.obs; // Use RxBool for reactivity

  final GlobalKey<FormState> signUpFromKey = GlobalKey<FormState>();
  var fullName = '';
  var email = '';
  var mobileNumber = '';
  var password = '';
  var confirmPassword = '';
  var address = '';

  static SignUpController get to => Get.find<SignUpController>(); // Add this line

  final MyButtonController myButtonController = MyButtonController();

  void onSignUp() {
    print(
        'Full Name: ${fullNameController.text}\nEmail: ${emailController.text}\nPassword: ${passwordController.text}');
    print('On Signup');
    createAccount(
      emailController.text,
      passwordController.text,
      mobileNumberController.text,
      fullNameController.text,
      addressController.text,
    );
  }

  void checkSignUp() {
    final isValid = signUpFromKey.currentState!.validate();
    if (!isValid) {
      print('The form is not valid');
      return;
    } else {
      print('Form is valid now');
      signUpFromKey.currentState!.save();
      onSignUp();
    }
  }

  Future<void> createAccount(
    String email,
    password,
    mobileNumber,
    fullName,
    address,
  ) async {
    // Mock implementation for UI-only app. Simulate network delay and success.
    myButtonController.isLoading.value = true; // Start loading
    try {
      await Future.delayed(const Duration(seconds: 1));

      // Simulate creating user and storing basic info locally (if needed)
      myButtonController.isLoading.value = false;
      print('Account Created Successfully');

      CustomSnackBar.show(
          title: 'Account Status', message: 'Account Created Successfully');
      Get.to(const MenuPage());
    } catch (e) {
      myButtonController.isLoading.value = false;
      print('Error Message: ${e.toString()}');
      CustomSnackBar.show(title: 'Error', message: e.toString());
      return;
    }
  }

  // @override
  // void onClose() {
  //   emailController.dispose();
  //   passwordController.dispose();
  //   fullNameController.dispose();
  //   mobileNumberController.dispose();
  //   confirmPasswordController.dispose();
  // }
}
