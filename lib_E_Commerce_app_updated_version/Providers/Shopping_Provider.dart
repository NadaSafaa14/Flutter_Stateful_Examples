import 'package:first_flutter_app/Models/Shopping_Model.dart';
import 'package:first_flutter_app/Services/Shopping_Service.dart';
import 'package:flutter/material.dart';

class ShoppingProvider extends ChangeNotifier {
  ShoppingModel? shoppingModel;
  String? errorMessage;

  Future<void> getProductsRequestData() async {
    try {
      errorMessage = null;

      shoppingModel = await ShoppingService.getProducts();
    } catch (e) {
      errorMessage = e.toString();
    }

    notifyListeners();
  }
}
