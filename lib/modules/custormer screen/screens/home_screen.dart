
import 'package:aahar/modules/custormer%20screen/screens/food_details_screen.dart';
import 'package:aahar/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 20.h,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Welcome Section
          Text(
            'Hello, Food Lover! 👋',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.lightText
            ),
          ),

          SizedBox(height: 6.h),

          Text(
            'What would you like to eat?',
            style: TextStyle(
              fontSize: 23.sp,
              fontWeight: FontWeight.bold,
              color:AppColors.darkBrown
            ),
          ),

          SizedBox(height: 20.h),

          // Search Bar
          Container(
            height: 52.h,
            decoration: BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.circular(12.r),
            ),

            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for food...',
                hintStyle: TextStyle(
                  color: AppColors.lightText,
                  fontSize: 14.sp,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.primary,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 15.h,
                ),
              ),
            ),
          ),

          SizedBox(height: 25.h),

          // Promotional Banner
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(18.r),
            ),

            child: Row(
              children: [

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'DELICIOUS DEALS',
                        style: TextStyle(
                          color: AppColors.white70,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8.h),

                      Text(
                        'Tasty Food,\nHappy Moments!',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8.h),

                      Text(
                        'Discover your favourite meals.',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                Text(
                  '🍔',
                  style: TextStyle(fontSize: 65.sp),
                ),
              ],
            ),
          ),

          SizedBox(height: 28.h),

          // Categories Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text(
                'Categories',
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              Text(
                'View All',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Category List
          SizedBox(
            height: 105.h,

            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [

                _categoryItem('🍔', 'Burger'),
                _categoryItem('🍕', 'Pizza'),
                _categoryItem('🍗', 'Chicken'),
                _categoryItem('🥗', 'Healthy'),
                _categoryItem('🍰', 'Desserts'),
              ],
            ),
          ),

          SizedBox(height: 28.h),

          // Popular Food Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text(
                'Popular Food',
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              Text(
                'View All',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Food Items
          SizedBox(
            height: 205.h,

            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [

_foodItem(
  'lib/assets/images/food/classic_burger.jpg',
  'Classic Burger',
  'AED 18',
),
_foodItem(
  'lib/assets/images/food/cheese_pizza.jpg',
  'Cheese Pizza',
  'AED 25',
),
_foodItem(
  'lib/assets/images/food/grilled_chicken.jpg',
  'Grilled Chicken',
  'AED 30',
),            ],
            ),
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  // Category Widget
  Widget _categoryItem(String emoji, String name) {
    return Container(
      width: 75.w,
      margin: EdgeInsets.only(right: 12.w),

      child: Column(
        children: [

          Container(
            height: 62.h,
            width: 62.w,

            decoration: BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.circular(18.r),
            ),

            alignment: Alignment.center,

            child: Text(
              emoji,
              style: TextStyle(fontSize: 27.sp),
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            name,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.darkBrown,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Food Item Widget
 
Widget _foodItem(String image, String name, String price) {
  return GestureDetector(
    onTap: () {
      Get.to(
        () => FoodDetailsScreen(
          image: image,
          name: name,
          price: price,
          description:
              'Enjoy our delicious $name, freshly prepared with great taste.',
        ),
      );
    },
    child: Container(
      width: 160.w,
      margin: EdgeInsets.only(right: 15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(15.r),
            ),
            child: Image.asset(
              image,
              height: 110.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color:AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

}
