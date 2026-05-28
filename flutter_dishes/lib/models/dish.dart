class Dish {
  final int? id;
  final String name;
  final String? description;
  final String category;
  final double price;

  Dish({
    this.id,
    required this.name,
    this.description,
    required this.category,
    required this.price,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      category: json['category'],
      price: double.parse(json['price'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'category': category,
      'price': price,
    };
  }
}
