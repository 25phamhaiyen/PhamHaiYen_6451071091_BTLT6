import 'package:btltb6/views/Bai5/pickColorScreen.dart';
import 'package:flutter/material.dart';
class Bai5HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<Bai5HomeScreen> {
  Color selectedColor = Colors.grey;

  void pickColor() async {
    final color = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PickColorScreen(),
      ),
    );

    if (color != null) {
      setState(() {
        selectedColor = color;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pick Color')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              width: 100,
              height: 100,
              color: selectedColor,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: pickColor,
              child: Text('Pick Color'),
            ),
          ],
        ),
      ),
    );
  }
}
