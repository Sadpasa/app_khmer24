class Product {
  final int id;
  final String title;
  final double price;
  final String category;
  final String location;
  final List<String> images;
  final String description;
  final String seller;
  final String phone;
  final String condition;
  final DateTime postedAt;
  final int views;
  final bool isOwn;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.location,
    required this.images,
    required this.description,
    required this.seller,
    required this.phone,
    required this.condition,
    required this.postedAt,
    this.views = 0,
    this.isOwn = false,
  });

  String get cover => images.first;
}
