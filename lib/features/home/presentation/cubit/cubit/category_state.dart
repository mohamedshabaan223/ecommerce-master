part of 'category_cubit.dart';

sealed class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

class CategorySuccess extends CategoryState {
  final List<Category> categoryList;

  CategorySuccess({required this.categoryList});
}

final class CategoryError extends CategoryState {
  final String errorMessage;

  CategoryError({required this.errorMessage});
}
