import 'package:aahar/modules/Auth/view/onboard_screen.dart';
// import 'package:aahar/modules/Auth/view/splash_screen.dart';
import 'package:aahar/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void main() {
  runApp(Aahar());
}

class Aahar extends StatelessWidget {
  const Aahar({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: "AAHAR",
          theme: ThemeData(
            primaryColor: AppColors.primary,
            primarySwatch: Colors.deepOrange,
            scaffoldBackgroundColor: AppColors.white,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              primary: AppColors.primary,
              secondary: AppColors.darkOrange,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.textPrimary,
              elevation: 0,
            ),
          ),
          home:OnboardingScreen()
        );
      },
    );
  }
}
