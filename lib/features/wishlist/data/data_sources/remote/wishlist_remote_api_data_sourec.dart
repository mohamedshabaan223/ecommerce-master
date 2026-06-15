import 'package:dio/dio.dart';
import 'package:ecommerce/core/error/app_exception.dart';
import 'package:ecommerce/core/resources/api_constants.dart';
import 'package:ecommerce/features/wishlist/data/data_sources/remote/wishlist_remote_data_source.dart';
import 'package:ecommerce/features/wishlist/data/models/wishlist_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: WishlistRemoteDataSource)
class WishlistRemoteApiDataSourec implements WishlistRemoteDataSource {
  final Dio dio;

  const WishlistRemoteApiDataSourec(this.dio);
  @override
  Future<WishlistResponse> addProductToWishlist(String productId) async {
    try {
      final response = await dio.post(
        ApiConstants.productWishlist,
        data: {
          'productId': productId,
        },
      );
      return WishlistResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(
          message: message ?? 'Faild to add Product to Wishlist');
    }
  }
}
