import 'package:ecommerce/features/products/domain/use_cases/product_use_case.dart';
import 'package:ecommerce/features/products/presentation/cubit/cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.productUseCase) : super(ProductInitial());
  final ProductUseCase productUseCase;
  int quantity = 1;
  Future<void> getAllProduct({String? categoryId}) async {
    emit(ProductLoading());
    final result = await productUseCase(categoryId: categoryId);
    result.fold(
      (failure) {
        emit(ProductError(errorMessage: failure.message));
      },
      (productList) => emit(ProductSuccess(productList: productList)),
    );
  }

  void getTotalPrice(int quantiy) {
    quantity = quantiy;
    emit(ChangeTotalPrice());
  }
}
