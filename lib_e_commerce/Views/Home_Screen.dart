import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_app/Providers/Shopping_Provider.dart';
import 'package:flutter_e_commerce_app/Views/Cart_Screen.dart';
import 'package:flutter_e_commerce_app/Views/Details_Screen.dart';
import 'package:flutter_e_commerce_app/Widgets/Custom_Product_Card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff123B63),
        foregroundColor: Colors.white,
        title: Text("Shopping"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen()));
          }, icon: Icon(Icons.shopping_cart_rounded)),
          SizedBox(width: 4),
        ],
      ),
      body: Consumer<ShoppingProvider>(
        builder: (context, value, child) {
          if (value.shoppingModel == null) {
            value.getProductsRequestData();
            return Center(
              child: CircularProgressIndicator(color: Color(0xff123B63)),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 0.75,
              ),
              itemCount: value.shoppingModel!.data.length,
              itemBuilder: (context, index) {
                final product = value.shoppingModel!.data[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailsScreen(product: product),
                      ),
                    );
                  },
                  child: CustomProductCard(
                    name: product["name"],
                    image: product["image"],
                    price: product["price"],
                    onPressed: () {},
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
