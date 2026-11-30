import 'package:dio/dio.dart';
import 'package:first_flutter_app/Core/Network/API_Constants.dart';
import 'package:first_flutter_app/Models/Shopping_Model.dart';

class ShoppingService {
  static Dio dio = Dio();

  static getProducts() async {
    try {
      Response response = await dio.get(
        "${ApiConstants.baseUrl}/products",
      );

      return ShoppingModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
