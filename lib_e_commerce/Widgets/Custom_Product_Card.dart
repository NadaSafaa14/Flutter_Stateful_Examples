import 'package:flutter/material.dart';

class CustomProductCard extends StatelessWidget {
  final String name;
  final String image;
  final num price;
  final VoidCallback onPressed; // Clean way to type void Function()

  const CustomProductCard({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(4),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(child: Image.network(image), maxRadius: 40),
            const SizedBox(height: 8),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              "\$$price",
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 30,
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: const Text(
                  "Add To Cart",
                  style: TextStyle(color: Color(0xff123B63), fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
