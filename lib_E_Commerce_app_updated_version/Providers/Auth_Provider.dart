import 'package:first_flutter_app/Models/Auth_Model.dart';
import 'package:first_flutter_app/Services/Auth_Service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {

  bool isPasswordVisible = false;
  bool isConfirmVisible = false;

  void togglePassword() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirm() {
    isConfirmVisible = !isConfirmVisible;
    notifyListeners();
  }

  AuthModel? signUpModel;
  AuthModel? logInModel;

  RegisterData({
    required String Name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    signUpModel = await AuthService.Register(
      Name: Name,
      Email: Email,
      Phone: Phone,
      Password: Password,
    );
    notifyListeners();
  }

  LoginData({required String Email, required String Password}) async {
    logInModel = await AuthService.LogIn(Email: Email, Password: Password);
    notifyListeners();
  }
}
