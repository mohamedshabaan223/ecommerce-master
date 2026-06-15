import 'package:dio/dio.dart';
import 'package:ecommerce/core/error/app_exception.dart';
import 'package:ecommerce/core/resources/api_constants.dart';
import 'package:ecommerce/features/home/data/data_source/remote/categories_remote_data_source.dart';
import 'package:ecommerce/features/home/data/models/categories_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CategoriesRemoteDataSource)
class CategoriesRemoteApiDataSource implements CategoriesRemoteDataSource {
  final Dio dio;

  const CategoriesRemoteApiDataSource(this.dio);

  @override
  Future<CategoriesResponse> getAllCategories() async {
    try {
      final response = await dio.get(ApiConstants.categoriesEndPoints);
      return CategoriesResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'failed to get categories');
    }
  }
}
