import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/app_exception.dart';
import 'package:ecommerce/core/error/failure.dart';
import 'package:ecommerce/features/products/data/data_source/remote/product_remote_data_source.dart';
import 'package:ecommerce/features/products/data/mapper/product_mapper.dart';
import 'package:ecommerce/features/products/domain/entities/product.dart';
import 'package:ecommerce/features/products/domain/repository/product_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource prodctRemoteDataSource;

  const ProductRepositoryImpl({required this.prodctRemoteDataSource});

  @override
  Future<Either<Failure, List<Product>>> getAllProducts(
      {String? categoryId}) async {
    try {
      final response =
          await prodctRemoteDataSource.getAllProduct(categoryId: categoryId);
      final result = response.data.map((e) => e.toEntity).toList();
      return Right(result);
    } on RemoteException catch (exception) {
      return Left(Failure(message: exception.message));
    }
  }
}
