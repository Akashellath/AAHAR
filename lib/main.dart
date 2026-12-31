import 'package:aahar/firebase_options.dart';
import 'package:aahar/modules/Auth/view/auth_wrapper.dart';


import 'package:aahar/modules/custormer%20screen/controller/auth_controller.dart';
import 'package:aahar/modules/custormer%20screen/login_screen.dart';
import 'package:aahar/theme/app_colours.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Register AuthController permanently
  Get.put(AuthController(), permanent: true);

  runApp(const Aahar());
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
    title: 'AAHAR',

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

  home: AuthWrapper(),
  );
},
    );
  }
}
