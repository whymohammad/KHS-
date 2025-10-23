import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/add_to_cart_controller/add_to_cart_controller.dart';
import 'controllers/auth_controller/signup/signup_controller.dart';
import 'controllers/my_button_controller.dart';
import 'pages/splash screen/splash_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase removed for UI-only build
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'KHS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashView(),
      initialBinding: InitialBindings(),
    );
  }
}

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(SignUpController());
    Get.put(MyButtonController());
    Get.put(AddToCartController());

    // Add other controllers or dependencies if needed
  }
}
