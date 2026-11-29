class ShoppingModel {

  bool status;
  String message;
  List<dynamic> data ;

  ShoppingModel({required this.status , required this.message , required this.data});

  factory ShoppingModel.FromJSON(Map<String,dynamic> json)
  {
    return ShoppingModel(data: json["data"], status: json["status"], message: json["message"]);
  }
}