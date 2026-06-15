import 'package:ecommerce/features/products/domain/entities/product.dart';

sealed class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<Product> productList;

  ProductSuccess({required this.productList});
}

class ProductError extends ProductState {
  final String errorMessage;

  ProductError({required this.errorMessage});
}

class ChangeTotalPrice extends ProductState {}
