import 'package:ecommerce/features/home/data/models/categories_response.dart';

abstract class CategoriesRemoteDataSource {
  Future<CategoriesResponse> getAllCategories();
}
