import 'package:aahar/modules/custormer%20screen/controller/onboarding_controller.dart';
import 'package:aahar/modules/custormer%20screen/screens/login_screen.dart';
import 'package:aahar/modules/custormer%20screen/screens/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';


import 'package:aahar/theme/app_colours.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final OnboardingController controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                 onPressed: () {
  controller.skipOnboarding();
},
                  child: Text(
                    'Skip',
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            // Onboarding Pages
            Expanded(
              child: PageView(
                controller: controller.pageController,

                onPageChanged: controller.onPageChanged,

                children: const [
                  OnboardingPage(
                    image: 'lib/assets/images/onboarding_food.png',
                    title: 'Discover Good Food',
                    description:
                        'Find delicious surplus food from restaurants near you.',
                  ),

                  OnboardingPage(
                    image: 'lib/assets/images/onboard_save_money.png',
                    title: 'Save Money',
                    description:
                        'Enjoy your favourite meals at amazing discounted prices.',
                  ),

                  OnboardingPage(
                    image: 'lib/assets/images/onboard_Reduce_Food_Waste.png',
                    title: 'Reduce Food Waste',
                    description:
                        'Help save delicious food and make our planet greener.',
                  ),
                ],
              ),
            ),

            // Animated Page Indicator
            Obx(() {
              return Padding(
                padding: EdgeInsets.only(bottom: 25.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      height: 8.h,

                      width: controller.currentPage.value == index ? 25.w : 8.w,

                      decoration: BoxDecoration(
                        color: controller.currentPage.value == index
                            ? Colors.white
                            : Colors.white54,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    );
                  }),
                ),
              );
            }),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 20.h),
              child: SizedBox(
                width: double.infinity,
                height: 55.h,
                child: ElevatedButton(
                  onPressed: () {
                    if (!controller.isLastPage) {
                      controller.nextPage();
                    } else {
                      Get.off(()=>LoginScreen());
                    }
                  },
                  child: Obx(
                    () => Text(
                      controller.isLastPage ? "Get Started" : 'Next',
                      style: TextStyle(fontSize: 18.sp),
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
