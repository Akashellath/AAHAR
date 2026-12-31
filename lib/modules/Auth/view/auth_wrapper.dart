
import 'package:aahar/modules/custormer%20screen/controller/auth_controller.dart';
import 'package:aahar/modules/custormer%20screen/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class AuthWrapper extends StatelessWidget {
  AuthWrapper({super.key});

  final AuthController controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {

      if (controller.currentUser.value == null) {

        return LoginScreen();

      } else {

        return const Scaffold(
          body: Center(
            child: Text('Welcome to AAHAR Home!'),
          ),
        );

      }

    });
  }
}
