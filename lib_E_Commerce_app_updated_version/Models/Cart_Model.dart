class CartModel {
  bool? status;
  String? message;
  List<dynamic> data;

  CartModel({
    this.status,
    this.message,
    required this.data,
  });

  factory CartModel.fromJSON(Map<String, dynamic> json) {
    return CartModel(
      status: json["status"],
      message: json["message"],
      data: json["data"] ?? [],
    );
  }
}