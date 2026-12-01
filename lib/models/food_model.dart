
// Model class to store food information
class FoodItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final String image;
  final String description;
  final bool isPopular;

  // Constructor to receive food information
  const FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.description,
    this.isPopular = false,
  });

  // Convert Map data into a FoodItem object
  factory FoodItem.fromMap(Map<String, dynamic> map) {
    return FoodItem(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      price: (map['price'] as num).toDouble(),
      image: map['image'],
      description: map['description'],
      isPopular: map['isPopular'] ?? false,
    );
  }
}
