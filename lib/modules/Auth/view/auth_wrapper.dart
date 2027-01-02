
import 'package:aahar/modules/custormer%20screen/controller/auth_controller.dart';
import 'package:aahar/modules/custormer%20screen/screens/customer_main_screen.dart';

import 'package:aahar/modules/custormer%20screen/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthWrapper extends StatelessWidget {
  AuthWrapper({super.key});

  final AuthController controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {

      // Step 1: Check loading
      if (controller.isLoading.value) {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      }

      // Step 2: Check authentication
      if (controller.currentUser.value == null) {
        return LoginScreen();
      }

      // Step 3: Show home screen
      return CustomerMainScreen();

    });
  }
}

