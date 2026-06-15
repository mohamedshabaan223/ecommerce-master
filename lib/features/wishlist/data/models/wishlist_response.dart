class WishlistResponse {
  String status;
  String message;
  List<String> data;

  WishlistResponse(
      {required this.status, required this.message, required this.data,});

  factory WishlistResponse.fromJson(Map<String, dynamic> json) {
    return WishlistResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      data: json['data'] as List<String>,
    );
  }
}
