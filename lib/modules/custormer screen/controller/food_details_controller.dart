import 'package:get/get.dart';

class FoodDetailsController extends GetxController {

  // Selected food quantity
  final RxInt quantity = 1.obs;

  // Increase quantity
  void increaseQuantity() {
    quantity.value++;
  }

  // Decrease quantity
  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }
}