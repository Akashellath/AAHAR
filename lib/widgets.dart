
import 'package:aahar/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  // AppBar title
  final String title;

  // Show or hide back button
  final bool showBackButton;

  // Optional action icons on the right side
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
        ),
      ),

      centerTitle: true,

      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,

      automaticallyImplyLeading: showBackButton,

      // Optional action buttons
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60.h);
}
