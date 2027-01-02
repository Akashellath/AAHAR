class CartItemModel {
  final String image;
  final String name;
  final String price;
  int quantity;

  CartItemModel({
    required this.image,
    required this.name,
    required this.price,
    this.quantity = 1,
  });
}