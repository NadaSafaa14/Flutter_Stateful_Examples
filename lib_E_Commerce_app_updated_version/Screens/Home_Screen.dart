import 'package:first_flutter_app/Providers/Cart_Provider.dart';
import 'package:first_flutter_app/Providers/Shopping_Provider.dart';
import 'package:first_flutter_app/Screens/Cart_Screen.dart';
import 'package:first_flutter_app/Screens/Details_Screen.dart';
import 'package:first_flutter_app/Widgets/Custom_Product_Card.dart';
import 'package:flutter/material.dart';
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
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart_rounded),
          ),
          SizedBox(width: 4),
        ],
      ),
      body: Consumer<ShoppingProvider>(
        builder: (context, value, child) {
          if (value.shoppingModel == null && value.errorMessage == null) {
            value.getProductsRequestData();
            return const Center(
              child: CircularProgressIndicator(color: Color(0xff123B63)),
            );
          }

          // Error
          if (value.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(value.errorMessage!),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      value.getProductsRequestData();
                    },
                    child: const Text("Try Again"),
                  ),
                ],
              ),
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
                final cartProvider = Provider.of<CartProvider>(context);

                final isAdded =
                    cartProvider.cartModel?.data.any(
                      (item) => item["productId"] == product["id"],
                    ) ??
                    false;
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
                    id: product["id"],
                    name: product["name"],
                    image: product["image"],
                    price: product["price"],
                    isAdded: isAdded,
                    onPressed: () async {
                      try {
                        await Provider.of<CartProvider>(
                          context,
                          listen: false,
                        ).addToCartData(productId: product["id"], quantity: 1);

                        value.changeProductStatus(product["id"]);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Product added to cart"),
                          ),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text("Error: $e")));
                      }
                    },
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
