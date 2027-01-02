
import 'package:aahar/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  final String title;
  final bool showBackButton;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.actions,
    this.leading,
    this.centerTitle = true,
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

      centerTitle: centerTitle,

      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,

      automaticallyImplyLeading: showBackButton,

      leading: leading,

      actions: actions,

      elevation: 0,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60.h);
}
