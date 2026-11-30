import 'package:dio/dio.dart';
import 'package:first_flutter_app/Core/Cache/Cache_Helper.dart';
import 'package:first_flutter_app/Core/Network/API_Constants.dart';
import 'package:first_flutter_app/Models/Auth_Model.dart';

class AuthService {
  static Dio dio = Dio();

  static Register({
    required String Name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    try {
      Response response = await dio.post(
        "${ApiConstants.baseUrl}/auth/register",
        data: {
          "Name": Name,
          "Email": Email,
          "Phone": Phone,
          "Password": Password,
        },
      );
      return AuthModel.fromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }

  static LogIn({required String Email, required String Password}) async {
    try {
      Response response = await dio.post(
        "${ApiConstants.baseUrl}/auth/login",
        data: {"Email": Email, "Password": Password},
      );
      
      AuthModel authModel = AuthModel.fromJSON(response.data);

      if (authModel.status == true) {
        String? token = response.data['data']?['token'];

        if (token != null) {
          await CacheHelper.saveData(key: 'token', value: token);
        }
      }

      return authModel;

    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
