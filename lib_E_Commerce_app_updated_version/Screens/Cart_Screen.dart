import 'package:first_flutter_app/Providers/Cart_Provider.dart';
import 'package:first_flutter_app/Widgets/Custom_List_Tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart"),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Color(0xff123B63),
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          if (value.cartModel == null) {
            value.getCartData();
            return const Center(
              child: CircularProgressIndicator(color: Color(0xff123B63)),
            );
          }

          if (value.cartModel!.data.isEmpty) {
            return const Center(child: Text("Your Cart Is Empty"));
          }

          return ListView.builder(
            itemCount: value.cartModel!.data.length,
            itemBuilder: (context, index) {
              final product = value.cartModel!.data[index];

              return CustomListTile(
                name: product["productName"],
                image: product["image"],
                price: product["price"],
                counter: product["quantity"],

                onAdd: () {
                  value.updateCartData(
                    id: product["id"],
                    quantity: product["quantity"] + 1,
                  );
                },

                onRemove: () {
                  if (product["quantity"] > 1) {
                    value.updateCartData(
                      id: product["id"],
                      quantity: product["quantity"] - 1,
                    );
                  }
                },
                onDelete: () async {
                  await value.deleteCartData(id: product["id"]);
                },
              );
            },
          );
        },
      ),
    );
  }
}
