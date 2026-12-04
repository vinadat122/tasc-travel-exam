class Place {
  const Place({
    required this.id,
    required this.name,
    required this.city,
    required this.rating,
    required this.imageUrl,
    required this.category,
  });

  final int id;
  final String name;
  final String city;
  final double rating;
  final String imageUrl;
  final String category;

  factory Place.fromJson(Map<String, dynamic> json) => Place(
        id: (json['id'] as num).toInt(),
        name: json['name'] as String,
        city: json['city'] as String,
        rating: (json['rating'] as num).toDouble(),
        imageUrl: json['imageUrl'] as String,
        category: json['category'] as String,
      );
}
