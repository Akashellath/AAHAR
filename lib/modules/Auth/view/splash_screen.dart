
import '/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';




class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

 late AnimationController controller;

  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;


  

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.elasticOut,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.3, 1.0),
      ),
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

             
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  height: 125.w,
                  width: 125.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(35.r),
                  ),
                  child: Icon(
                    Icons.restaurant,
                    size: 68.sp,
                    color: AppColors.primary,
                  ),
                ),
              ),

              SizedBox(height: 30.h),

              // Animated Brand and Tagline
              FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [

                    // Brand Name
                    Text(
                      'AAHAR',
                      style: GoogleFonts.outfit(
                        fontSize: 46.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 5,
                      ),
                    ),

                    SizedBox(height: 12.h),

                   
                    Text(
                      'Good food.\nBetter prices.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        fontSize: 27.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.15,
                      ),
                    ),

                    SizedBox(height: 20.h),

                   
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 18.w,
                        vertical: 11.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(30.r),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Text(
                        'SAVE FOOD  •  SAVE MONEY',
                        style: GoogleFonts.dmSans(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),

                    SizedBox(height: 25.h),

                    Text(
                      'LESS WASTE. MORE GOODNESS.',
                      style: GoogleFonts.dmSans(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white70,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
