import 'package:flutter/material.dart';

class PickColorScreen extends StatelessWidget {
  final List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Choose Color')),
      body: ListView(
        children: colors.map((color) {
          return ListTile(
            title: Text(color.toString()),
            trailing: Container(
              width: 30,
              height: 30,
              color: color,
            ),
            onTap: () {
              Navigator.pop(context, color); // 🔥 trả dữ liệu
            },
          );
        }).toList(),
      ),
    );
  }
}
