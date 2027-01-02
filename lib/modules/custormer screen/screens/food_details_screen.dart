import 'package:aahar/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aahar/modules/custormer%20screen/controller/cart_controller.dart';
import '../controller/food_details_controller.dart';

class FoodDetailsScreen extends StatelessWidget {
  final String image;
  final String name;
  final String price;
  final String description;

  FoodDetailsScreen({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.description,
  });

  final FoodDetailsController controller = Get.put(FoodDetailsController());

  final CartController cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,

      appBar: AppBar(
        title: const Text('Food Details'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Food Image
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.asset(
                image,
                width: double.infinity,
                height: 250.h,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 20.h),

            // Food Name
            Text(
              name,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            SizedBox(height: 10.h),

            // Food Price
            Text(
              price,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            SizedBox(height: 20.h),

            // Description
            Text(
              'Description',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              description,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.black87,
                height: 1.5,
              ),
            ),

            SizedBox(height: 25.h),

            // Quantity Section
            Text(
              'Quantity',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            SizedBox(height: 12.h),

            Row(
              children: [
                // Decrease Button
                IconButton(
                  onPressed: controller.decreaseQuantity,
                  icon: const Icon(Icons.remove),
                  color: AppColors.primary,
                ),

                // Quantity
                Obx(
                  () => Text(
                    '${controller.quantity.value}',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Increase Button
                IconButton(
                  onPressed: controller.increaseQuantity,
                  icon: const Icon(Icons.add),
                  color: AppColors.primary,
                ),
              ],
            ),

            SizedBox(height: 30.h),

            // Add to Cart Button
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () {
                  cartController.addToCart(
                    image: image,
                    name: name,
                    price: price,
                    quantity: controller.quantity.value,
                  );

                  Get.snackbar(
                    'AAHAR',
                    '$name added to cart!',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  'Add to Cart',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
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
