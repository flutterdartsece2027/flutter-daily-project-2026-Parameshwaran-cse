class Bike {
  final int id;
  final String name;
  final String price;

  Bike({
    required this.id,
    required this.name,
    required this.price,
  });

  factory Bike.fromJson(Map<String, dynamic> json) {
    return Bike(
      id: json['id'] as int,
      name: (json['title'] ?? json['name'] ?? "").toString().split(' ').first.toUpperCase(),
      price: (json['body'] ?? json['price'] ?? (json['id'] * 1000).toString()).toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': name, // Mapping back to 'title' for JSONPlaceholder compatibility
      'body': price, // Mapping back to 'body'
    };
  }

  // Helper for manual object creation when name/price are provided directly
  factory Bike.create({required int id, required String name, required String price}) {
    return Bike(id: id, name: name, price: price);
  }
}
