import 'package:ecommerce/features/home/domian/entities/category.dart';
import 'package:ecommerce/features/home/domian/use_cases/category_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'category_state.dart';

@lazySingleton
class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this.categoryUseCase) : super(CategoryInitial());

  final CategoryUseCase categoryUseCase;

  Future<void> getAllCategory() async {
    emit(CategoryLoading());
    final result = await categoryUseCase();
    result.fold(
      (failure) => emit(CategoryError(errorMessage: failure.message)),
      (category) => emit(CategorySuccess(categoryList: category)),
    );
  }
}
