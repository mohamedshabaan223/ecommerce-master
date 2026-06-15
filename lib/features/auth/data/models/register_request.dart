class RegisterRequest {
  String email;
  String password;
  String phone;
  String name;
  RegisterRequest(this.email, this.name, this.password, this.phone);
  Map<String, dynamic> toJson() => {
        "name": name,
        "email": email,
        "password": password,
        "rePassword": password,
        "phone": phone
      };
}
