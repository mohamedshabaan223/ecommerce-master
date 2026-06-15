import 'package:ecommerce/features/auth/data/models/user_response.dart';

class RegisterResponse {
  String message;
  UserResponse userResponse;
  String token;

  RegisterResponse(
      {required this.message, required this.userResponse, required this.token});

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      message: json['message'] as String,
      userResponse:
          UserResponse.fromJson(json['userRespons'] as Map<String, dynamic>),
      token: json['token'] as String,
    );
  }
}
