import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  String name;
  String image;
  num price;
  int counter;

  CustomListTile({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.counter
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 15,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white12,
            borderRadius: BorderRadius.circular(20),
          ),
          child: ListTile(
            title: Text(name),
            subtitle: Text("$price\$"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.add_circle, color: Colors.teal),
                    ),
                    SizedBox(width: 4),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.remove_circle, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
            leading: Image.network(
              image,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.image_not_supported_outlined);
              },
            ),
          ),
        ),
      ),
    );
  }
}
