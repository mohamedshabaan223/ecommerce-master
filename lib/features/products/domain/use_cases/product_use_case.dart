import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/failure.dart';

import 'package:ecommerce/features/products/domain/entities/product.dart';
import 'package:ecommerce/features/products/domain/repository/product_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ProductUseCase {
  final ProductRepository productRepository;

  const ProductUseCase(this.productRepository);

  Future<Either<Failure, List<Product>>> call({String? categoryId}) =>
      productRepository.getAllProducts(categoryId: categoryId);
}
