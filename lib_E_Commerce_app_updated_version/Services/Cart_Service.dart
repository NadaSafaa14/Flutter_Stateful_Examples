import 'package:dio/dio.dart';
import 'package:first_flutter_app/Core/Cache/Cache_Helper.dart';
import 'package:first_flutter_app/Core/Network/API_Constants.dart';
import 'package:first_flutter_app/Models/Cart_Model.dart';

class CartService {
  static final Dio dio = Dio();

  static Options getOptions() {
    final token = CacheHelper.getData(key: "token");

    if (token == null) {
      throw Exception("Token not found Please login first");
    }

    return Options(
      headers: {
        "Authorization": "Bearer $token",
      },
    );
  }

  static getCart() async {
    final response = await dio.get(
      "${ApiConstants.baseUrl}/Cart",
      options: getOptions(),
    );

    return CartModel.fromJSON(response.data);
  }

  static addToCart({
    required int productId,
    required int quantity,
  }) async {
    final response = await dio.post(
      "${ApiConstants.baseUrl}/Cart",
      data: {
        "ProductId": productId,
        "Quantity": quantity,
      },
      options: getOptions(),
    );

    return response.data;
  }

  static updateCart({
    required int id,
    required int quantity,
  }) async {
    final response = await dio.put(
      "${ApiConstants.baseUrl}/Cart/$id",
      data: {
        "Quantity": quantity,
      },
      options: getOptions(),
    );

    return response.data;
  }

  static deleteCart({
    required int id,
  }) async {
    final response = await dio.delete(
      "${ApiConstants.baseUrl}/Cart/$id",
      options: getOptions(),
    );

    return response.data;
  }
}