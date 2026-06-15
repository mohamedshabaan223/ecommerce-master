import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/Failure.dart';
import 'package:ecommerce/core/error/app_exception.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/local_data_sources.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_data_sources.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domain/entities/user_model.dart';
import 'package:ecommerce/features/auth/domain/mapper/user_mapper.dart';
import 'package:ecommerce/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSources authDataSources;
  final LocalDataSourses localDataSourses;
  const AuthRepositoryImpl(this.authDataSources, this.localDataSourses);
  @override
  Future<Either<Failure, UserModel>> signIn(LoginRequest request) async {
    try {
      final response = await authDataSources.signIn(request);
      await localDataSourses.saveToken(response.token);
      return right(response.userResponse.userResponseToUserModel());
    } on AppException catch (exception) {
      return left(Failure(message: exception.message));
    }
  }

  @override
  Future<Either<Failure, UserModel>> signUp(RegisterRequest request) async {
    try {
      final response = await authDataSources.signUp(request);
      await localDataSourses.saveToken(response.token);
      return right(response.userResponse.userResponseToUserModel());
    } on AppException catch (exception) {
      return left(Failure(message: exception.message));
    }
  }
}
