import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/Failure.dart';
import 'package:ecommerce/features/home/domian/entities/category.dart';
import 'package:ecommerce/features/home/domian/repositories/category_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CategoryUseCase {
  final CategoryRepository categoryRepository;
  const CategoryUseCase(this.categoryRepository);
  Future<Either<Failure, List<Category>>> call() =>
      categoryRepository.getAllCategories();
}
