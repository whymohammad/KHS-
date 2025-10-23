// ignore_for_file: annotate_overrides

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:khs/controllers/forgot_password_controller/forgot_password_controller.dart';
import 'package:khs/utils/styles.dart';
import 'package:khs/validations/validator.dart';
import 'package:khs/widgets/button.dart';
import 'package:khs/widgets/textfield.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  Widget build(BuildContext context) {
    ForgotPasswordController forgotPasswordController =
        Get.put(ForgotPasswordController());
    double size = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Recover You password',
          style: MyFontStyle.subtitleText.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                child: Form(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    key: forgotPasswordController.signInFromKey,
                    child: Column(
                      children: [
                        SizedBox(height: size * 0.05),
                        MyTextfield(
                          textEditingController:
                              forgotPasswordController.emailController,
                          hintText: "Email",
                          prefixIcon: Icons.person,
                          onSaved: (value) {
                            forgotPasswordController.email = value!;
                          },
                          validator: (v) {
                            return Validator().validateEmail(v!);
                          },
                        ),
                        SizedBox(height: size * 0.02),
                        MyButton(
                            isUpdated: true,
                            controller:
                                ForgotPasswordController.to.myButtonController,
                            btnText: 'Submit',
                            onTap: () {
                              forgotPasswordController.resetPassword();
                              // signInController.onSignIn(),
                            }),
                      ],
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
