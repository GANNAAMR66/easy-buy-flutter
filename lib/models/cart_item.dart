class CartItem {

  final String id;
  final String title;
  final String subtitle;
  final double price;
  final String image;
  int quantity;

  CartItem({

    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.image,
    this.quantity = 1,
  });
}