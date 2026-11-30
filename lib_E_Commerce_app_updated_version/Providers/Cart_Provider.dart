import 'package:first_flutter_app/Models/Cart_Model.dart';
import 'package:first_flutter_app/Services/Cart_Service.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;

  getCartData() async {
    cartModel = await CartService.getCart();
    notifyListeners();
  }

  addToCartData({required int productId, required int quantity}) async {
    await CartService.addToCart(productId: productId, quantity: quantity);

    await getCartData();
  }

  updateCartData({required int id, required int quantity}) async {
    await CartService.updateCart(id: id, quantity: quantity);

    await getCartData();
  }

  deleteCartData({required int id}) async {
    await CartService.deleteCart(id: id);

    await getCartData();
  }
}
