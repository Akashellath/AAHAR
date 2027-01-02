import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutController extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();

  final RxString selectedPayment = 'Cash on Delivery'.obs;

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    super.onClose();
  }

bool validateAddress() {
  if (nameController.text.trim().isEmpty) {
    Get.snackbar('Required', 'Please enter your full name');
    return false;
  }

  if (phoneController.text.trim().isEmpty) {
    Get.snackbar('Required', 'Please enter your phone number');
    return false;
  }

  if (addressController.text.trim().isEmpty) {
    Get.snackbar('Required', 'Please enter your delivery address');
    return false;
  }

  if (cityController.text.trim().isEmpty) {
    Get.snackbar('Required', 'Please enter your city or area');
    return false;
  }

  return true;
}

}