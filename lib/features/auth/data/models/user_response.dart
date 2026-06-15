class UserResponse {
  String name;
  String email;
  String role;

  UserResponse({required this.name, required this.email, required this.role});

  factory UserResponse.fromJson(Map<String, dynamic> json) => UserResponse(
        name: json['name'] as String,
        email: json['email'] as String,
        role: json['role'] as String,
      );
}
