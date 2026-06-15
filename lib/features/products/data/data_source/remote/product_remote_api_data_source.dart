import 'package:dio/dio.dart';
import 'package:ecommerce/core/error/app_exception.dart';
import 'package:ecommerce/core/resources/api_constants.dart';
import 'package:ecommerce/features/products/data/data_source/remote/product_remote_data_source.dart';
import 'package:ecommerce/features/products/data/models/product_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRemoteDataSource)
class ProductRemoteApiDataSource implements ProductRemoteDataSource {
  final Dio dio;
  ProductRemoteApiDataSource({required this.dio});

  @override
  Future<ProductResponse> getAllProduct({String? categoryId}) async {
    try {
      final response =
          await dio.get(ApiConstants.proudcutsEndPoints, queryParameters: {
        if (categoryId != null) 'category': categoryId,
      });
      return ProductResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        print('=== DIO ERROR TYPE: ${exception.type} ===');
        print('=== DIO ERROR MESSAGE: ${exception.message} ===');
        print('=== DIO STATUS CODE: ${exception.response?.statusCode} ===');
        print('=== DIO RESPONSE: ${exception.response?.data} ===');
        message = exception.response?.data['message'];
      } else {
        print('=== UNKNOWN ERROR: $exception ===');
      }
      throw RemoteException(message: message ?? 'Failed to get Products');
    }
  }
}
