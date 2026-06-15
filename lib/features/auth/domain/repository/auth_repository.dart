import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/Failure.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domain/entities/user_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserModel>> signIn(LoginRequest request);
  Future<Either<Failure, UserModel>> signUp(RegisterRequest request);
}
