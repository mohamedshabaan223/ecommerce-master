import 'package:ecommerce/features/auth/data/models/user_response.dart';

class LoginResponse {
  String message;
  UserResponse userResponse;
  String token;

  LoginResponse(
      {required this.message, required this.userResponse, required this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        message: json['message'] as String,
        userResponse:
            UserResponse.fromJson(json['user'] as Map<String, dynamic>),
        token: json['token'] as String,
      );
}
