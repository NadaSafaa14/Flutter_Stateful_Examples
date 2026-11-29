class AuthModel {
  bool? status;
  String? message; 

  AuthModel({this.status, this.message});

  factory AuthModel.fromJSON(Map<String, dynamic> json) {
    return AuthModel(
      status: json["status"],
      message: json["message"],
    );
  }
}