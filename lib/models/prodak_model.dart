class ProdakModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double rate;
  final int count;

  ProdakModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rate,
    required this.count,
  });

  factory ProdakModel.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'];
    double rate = 0.0;
    int count = 0;
    if (rating != null && rating is Map) {
      rate = (rating['rate'] ?? 0).toDouble();
      count = (rating['count'] ?? 0) as int;
    }

    return ProdakModel(
      id: json['id'] as int,
      title: json['title'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rate: rate,
      count: count,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'description': description,
    'category': category,
    'image': image,
    'rating': {'rate': rate, 'count': count},
  };
}
