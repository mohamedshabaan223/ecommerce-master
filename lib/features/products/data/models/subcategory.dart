class Subcategory {
  final String id;
  final String name;
  final String slug;
  final String category;

  Subcategory({
    required this.id,
    required this.name,
    required this.slug,
    required this.category,
  });

  factory Subcategory.fromJson(Map<String, dynamic> json) => Subcategory(
        id: json['_id'] as String,
        name: json['name'] as String,
        slug: json['slug'] as String,
        category: json['category'] as String,
      );
}
