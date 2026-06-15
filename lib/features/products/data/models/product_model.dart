import 'package:ecommerce/features/home/data/models/category_model.dart';
import 'package:ecommerce/features/products/data/models/brand.dart';
import 'package:ecommerce/features/products/data/models/subcategory.dart';

class ProductModel {
  int sold;
  List<String> images;
  List<Subcategory> subcategory;
  int ratingsQuantity;
  String id;
  String title;
  String slug;
  String description;
  int quantity;
  int price;
  String imageCover;
  CategoryModel? category;
  Brand? brand;
  double ratingsAverage;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? priceAfterDiscount;

  ProductModel({
    required this.sold,
    required this.images,
    required this.subcategory,
    required this.ratingsQuantity,
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.quantity,
    required this.price,
    required this.imageCover,
    this.category,
    this.brand,
    required this.ratingsAverage,
    this.createdAt,
    this.updatedAt,
    this.priceAfterDiscount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        sold: json['sold'] as int,
        images: (json['images'] as List<dynamic>).cast<String>(),
        subcategory: (json['subcategory'] as List<dynamic>)
            .map((e) => Subcategory.fromJson(e as Map<String, dynamic>))
            .toList(),
        ratingsQuantity: json['ratingsQuantity'] as int,
        id: json['_id'] as String,
        title: json['title'] as String,
        slug: json['slug'] as String,
        description: json['description'] as String,
        quantity: json['quantity'] as int,
        price: json['price'] as int,
        imageCover: json['imageCover'] as String,
        category: json['category'] == null
            ? null
            : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
        brand: json['brand'] == null
            ? null
            : Brand.fromJson(json['brand'] as Map<String, dynamic>),
        ratingsAverage: (json['ratingsAverage'] as num).toDouble(),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt'] as String),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt'] as String),
        priceAfterDiscount: json['priceAfterDiscount'] as int?,
      );
}
