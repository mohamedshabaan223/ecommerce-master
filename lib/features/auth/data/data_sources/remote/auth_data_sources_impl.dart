import 'package:dio/dio.dart';
import 'package:ecommerce/core/error/app_exception.dart';
import 'package:ecommerce/core/resources/api_constants.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_data_sources.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/login_response.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/models/register_response.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: AuthDataSources)
class AuthDataSourcesImpl implements AuthDataSources {
  final Dio dio;

  const AuthDataSourcesImpl(this.dio);

  @override
  Future<LoginResponse> signIn(LoginRequest request) async {
    try {
      final response =
          await dio.post(ApiConstants.signInEndPoints, data: request.toJson());
      return LoginResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'there was error in dio');
    }
  }

  @override
  Future<RegisterResponse> signUp(RegisterRequest request) async {
    try {
      final response =
          await dio.post(ApiConstants.signUpEndPoints, data: request.toJson());
      return RegisterResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'there was error in dio');
    }
  }
}
