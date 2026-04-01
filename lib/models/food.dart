class Food {
  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final String image;

  final List<String> ingredients;
  final double rating; 
  final int calories; 

  bool isFavorite;
  int quantity;

  Food({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.image,
    required this.ingredients,
    required this.rating,
    required this.calories,
    this.isFavorite = false,
    this.quantity = 0,
  });
}