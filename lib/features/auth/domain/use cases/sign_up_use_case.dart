import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/Failure.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domain/entities/user_model.dart';
import 'package:ecommerce/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class SignUpUseCase {
  final AuthRepository authRepository;
  const SignUpUseCase(this.authRepository);
  Future<Either<Failure, UserModel>> call(RegisterRequest request) =>
      authRepository.signUp(request);
}
