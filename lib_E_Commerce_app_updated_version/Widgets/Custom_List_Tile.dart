import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final String name;
  final String image;
  final num price;
  final int counter;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onDelete;

  const CustomListTile({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.counter,
    required this.onAdd,
    required this.onRemove,
    required this.onDelete,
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
                IconButton(
                  onPressed: onAdd,
                  icon: Icon(Icons.add_circle, color: Color(0xff123B63)),
                ),

                Text("$counter"),

                IconButton(
                  onPressed: onRemove,
                  icon: Icon(Icons.remove_circle, color: Colors.red),
                ),

                IconButton(
                  onPressed: onDelete,
                  icon: Icon(Icons.delete, color: Colors.red),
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
