import 'package:aahar/modules/custormer%20screen/controller/login_controller.dart';
import 'package:aahar/modules/custormer%20screen/register_screen.dart';
import 'package:aahar/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:  Padding(
  padding: EdgeInsets.all(25.w),
  child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [

    // Welcome Text
    Text('Welcome to AAHAR'),

    SizedBox(height: 30.h),

    // Email Field
    TextFormField(
      controller: controller.emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        hintText: 'Enter your email',
      ),
    ),

    // Add Password Field HERE 👇
    SizedBox(height: 20.h),

    Obx(
      () => TextFormField(
        controller: controller.passwordController,
        obscureText: controller.isPasswordHidden.value,
        decoration: InputDecoration(
          hintText: 'Enter your password',
          suffixIcon: IconButton(
            onPressed: controller.togglePasswordVisibility,
            icon: Icon(
              controller.isPasswordHidden.value
                  ? Icons.visibility_off
                  : Icons.visibility,
            ),
          ),
        ),
      ),
    ),SizedBox(height: 30.h),

Obx(
  () => SizedBox(
    width: double.infinity,
    height: 55.h,
    child: ElevatedButton(
      onPressed: controller.isLoading.value
          ? null
          : controller.login,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      child: controller.isLoading.value
          ? SizedBox(
              height: 22.h,
              width: 22.w,
              child: const CircularProgressIndicator(
                color: AppColors.white,
                strokeWidth: 2,
              ),
            )
          : Text(
              'Login',
              style: TextStyle(
                fontSize: 18.sp,
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
    ),
  ),
),SizedBox(height: 20.h),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text(
      "Don't have an account?",
      style: TextStyle(
        fontSize: 14.sp,
      ),
    ),

    TextButton(
      onPressed: () {
        Get.to(() => RegisterScreen());
      },
      child: Text(
        'Register',
        style: TextStyle(
          fontSize: 14.sp,
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ],
),

  ],
)
),
      ),
    );
  }
}