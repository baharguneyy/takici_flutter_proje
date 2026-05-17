class Product {
  final int id;
  final String title;
  final String subtitle;
  final String description;
  final double price;
  final List<String> specifications;
  final String imageUrl;

  Product({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.price,
    required this.specifications,
    required this.imageUrl,
  });
}