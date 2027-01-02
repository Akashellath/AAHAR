
import 'package:aahar/theme/app_colours.dart';
import 'package:aahar/modules/custormer%20screen/controller/checkout_controller.dart';
import 'package:aahar/modules/custormer%20screen/controller/cart_controller.dart';
import 'package:aahar/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatelessWidget {
  CheckoutScreen({super.key});

  final CheckoutController controller =
      Get.put(CheckoutController());

  final CartController cartController =
      Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Checkout',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Delivery Address',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            SizedBox(height: 20.h),

            _buildTextField(
              controller: controller.nameController,
              label: 'Full Name',
              icon: Icons.person_outline,
            ),

            SizedBox(height: 15.h),

            _buildTextField(
              controller: controller.phoneController,
              label: 'Phone Number',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),

            SizedBox(height: 15.h),

            _buildTextField(
              controller: controller.addressController,
              label: 'Building / Street Address',
              icon: Icons.location_on_outlined,
              maxLines: 2,
            ),

            SizedBox(height: 15.h),

            _buildTextField(
              controller: controller.cityController,
              label: 'City / Area',
              icon: Icons.location_city_outlined,
            ),
            SizedBox(height: 25.h),

Text(
  'Payment Method',
  style: TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.darkBrown,
  ),
),

SizedBox(height: 15.h),
Obx(() => RadioGroup<String>(
  groupValue: controller.selectedPayment.value,
  onChanged: (value) {
    if (value != null) {
      controller.selectedPayment.value = value;
    }
  },
  child: Column(
    children: [
      RadioListTile<String>(
        value: 'Cash on Delivery',
        activeColor: AppColors.primary,
        title: const Text('Cash on Delivery'),
        secondary: const Icon(Icons.money),
      ),

      RadioListTile<String>(
        value: 'Online Payment',
        activeColor: AppColors.primary,
        title: const Text('Online Payment'),
        secondary: const Icon(Icons.payment),
      ),
    ],
  ),
)),SizedBox(height: 30.h),

SizedBox(
  width: double.infinity,
  height: 55.h,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    ),
    onPressed: () {
      if (controller.validateAddress()) {
        Get.snackbar(
          'Success',
          'Address validated successfully!',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    },
    child: Text(
      'Place Order',
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  ),
),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.primary),
        filled: true,
        fillColor: AppColors.cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
