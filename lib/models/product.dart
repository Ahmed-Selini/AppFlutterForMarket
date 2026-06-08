class Product {
  const Product(
      {required this.id,
      required this.title,
      required this.descreption,
      required this.oldPrice,
      required this.price,
      required this.imageURL,
      required this.category});

  final String id;
  final String title;
  final String descreption;
  final double oldPrice;
  final double price;
  final List<String> imageURL;
  final Category category;
}

enum Category { smartPhone, smartWatch, computer, smartTV, accessoire }

