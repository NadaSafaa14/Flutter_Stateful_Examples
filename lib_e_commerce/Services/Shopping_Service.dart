import 'package:dio/dio.dart';
import 'package:flutter_e_commerce_app/Models/Shopping_Model.dart';

class ShoppingService {
  static Dio dio = Dio();

  static getProducts() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );

      return ShoppingModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
