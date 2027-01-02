import 'package:aahar/data/models/cart_item_model.dart';
import 'package:get/get.dart';

class CartController extends GetxController {

  final RxList<CartItemModel> cartItems =
      <CartItemModel>[].obs;

      final double deliveryFee = 5.0;

      double get grandTotal {
  return totalPrice + deliveryFee;
}

      void addToCart({
  required String image,
  required String name,
  required String price,
  required int quantity,
}) {
  // Check whether the food already exists
  int index = cartItems.indexWhere(
    (item) => item.name == name,
  );

  if (index != -1) {
    // Increase existing quantity
    cartItems[index].quantity += quantity;

    // Notify GetX about the change
    cartItems.refresh();
  } else {
    // Add new food item
    cartItems.add(
      CartItemModel(
        image: image,
        name: name,
        price: price,
        quantity: quantity,
      ),
    );
  }
}

void decreaseCartQuantity(int index) {
  if (cartItems[index].quantity > 1) {
    cartItems[index].quantity--;
    cartItems.refresh();
  }
}

void removeFromCart(int index) {
  cartItems.removeAt(index);
}

double get totalPrice {
  double total = 0;

  for (var item in cartItems) {
    double itemPrice = double.parse(
      item.price.replaceAll('AED ', ''),
    );

    total += itemPrice * item.quantity;
  }

  return total;
}

}