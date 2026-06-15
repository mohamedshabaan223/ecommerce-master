import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/Failure.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/domain/entities/user_model.dart';
import 'package:ecommerce/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class SignInUseCase {
  final AuthRepository authRepository;
  const SignInUseCase(this.authRepository);
  Future<Either<Failure, UserModel>> call(LoginRequest request) =>
      authRepository.signIn(request);
}
