
import 'package:aahar/modules/custormer%20screen/controller/register_controller.dart';
import 'package:aahar/theme/app_colours.dart';
import 'package:aahar/widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final RegisterController controller =
      Get.put(RegisterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Create Account',
      ),

     
      
body: Padding(
  padding: EdgeInsets.all(25.w),
  child: Column(
    children: [

      SizedBox(height: 30.h),

      Text(
        'Create your account',
        style: TextStyle(
          fontSize: 26.sp,
          fontWeight: FontWeight.bold,
        ),
      ),

      SizedBox(height: 10.h),

      Text(
        'Join AAHAR and help reduce food waste.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14.sp,
          color: Colors.grey,
        ),
      ),

      SizedBox(height: 35.h),

      // Full Name Field
      TextFormField(
        controller: controller.nameController,
        keyboardType: TextInputType.name,
        style: TextStyle(fontSize: 16.sp),
        decoration: InputDecoration(
          hintText: 'Enter your full name',
          hintStyle: TextStyle(fontSize: 14.sp),
          prefixIcon: Icon(
            Icons.person_outline,
            size: 22.sp,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
SizedBox(height: 20.h),

// Email Field
TextFormField(
  controller: controller.emailController,
  keyboardType: TextInputType.emailAddress,
  style: TextStyle(fontSize: 16.sp),
  decoration: InputDecoration(
    hintText: 'Enter your email',
    hintStyle: TextStyle(fontSize: 14.sp),
    prefixIcon: Icon(
      Icons.email_outlined,
      size: 22.sp,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
    ),
  ),
),

SizedBox(height: 20.h),

// Password Field
Obx(
  () => TextFormField(
    controller: controller.passwordController,
    obscureText: controller.isPasswordHidden.value,
    style: TextStyle(fontSize: 16.sp),
    decoration: InputDecoration(
      hintText: 'Enter your password',
      hintStyle: TextStyle(fontSize: 14.sp),

      prefixIcon: Icon(
        Icons.lock_outline,
        size: 22.sp,
      ),

      suffixIcon: IconButton(
        onPressed: controller.togglePasswordVisibility,
        icon: Icon(
          controller.isPasswordHidden.value
              ? Icons.visibility_off
              : Icons.visibility,
          size: 22.sp,
        ),
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    ),
  ),
),

SizedBox(height: 20.h),

// Confirm Password Field
Obx(
  () => TextFormField(
    controller: controller.confirmPasswordController,
    obscureText: controller.isConfirmPasswordHidden.value,
    style: TextStyle(fontSize: 16.sp),
    decoration: InputDecoration(
      hintText: 'Confirm your password',
      hintStyle: TextStyle(fontSize: 14.sp),

      prefixIcon: Icon(
        Icons.lock_outline,
        size: 22.sp,
      ),

      suffixIcon: IconButton(
        onPressed: controller.toggleConfirmPasswordVisibility,
        icon: Icon(
          controller.isConfirmPasswordHidden.value
              ? Icons.visibility_off
              : Icons.visibility,
          size: 22.sp,
        ),
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    ),
  ),
),

SizedBox(height: 30.h),

// Register Button

Obx(
  () => SizedBox(
    width: double.infinity,
    height: 55.h,
    child: ElevatedButton(
      onPressed: controller.isLoading.value
          ? null
          : controller.validateRegistration,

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
              'Create Account',
              style: TextStyle(
                fontSize: 18.sp,
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
    ),
  ),
),


    ],
  ),
),

    );
  }
}
