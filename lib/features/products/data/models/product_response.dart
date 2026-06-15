import 'package:ecommerce/features/home/data/models/metadata.dart';
import 'package:ecommerce/features/products/data/models/product_model.dart';

class ProductResponse {
  int results;
  Metadata metadata;
  List<ProductModel> data;

  ProductResponse(
      {required this.results, required this.metadata, required this.data});

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    return ProductResponse(
      results: json['results'] as int,
      metadata: Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
