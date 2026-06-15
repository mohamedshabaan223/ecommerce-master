import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/Failure.dart';
import 'package:ecommerce/core/error/app_exception.dart';
import 'package:ecommerce/features/home/data/data_source/remote/categories_remote_data_source.dart';
import 'package:ecommerce/features/home/data/mapper/category_mapper.dart';
import 'package:ecommerce/features/home/domian/entities/category.dart';
import 'package:ecommerce/features/home/domian/repositories/category_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository {
  final CategoriesRemoteDataSource categoriesRemoteDataSource;
  const CategoryRepositoryImpl(this.categoriesRemoteDataSource);
  @override
  Future<Either<Failure, List<Category>>> getAllCategories() async {
    try {
      final response = await categoriesRemoteDataSource.getAllCategories();
      final result = response.data.map((e) => e.toEntity()).toList();
      return Right(result);
    } on RemoteException catch (exception) {
      return Left(Failure(message: exception.message));
    }
  }
}
