import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/Failure.dart';
import 'package:ecommerce/features/home/domian/entities/category.dart';

abstract class CategoryRepository {
  Future<Either<Failure, List<Category>>> getAllCategories();
}
