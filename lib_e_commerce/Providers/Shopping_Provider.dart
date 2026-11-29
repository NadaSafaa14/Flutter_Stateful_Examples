import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_app/Models/Shopping_Model.dart';
import 'package:flutter_e_commerce_app/Services/Shopping_Service.dart';

class ShoppingProvider extends ChangeNotifier
{
  ShoppingModel? shoppingModel;

    Future<void> getProductsRequestData() async
    {
    shoppingModel = await ShoppingService.getProducts();
    notifyListeners();
  }
}