import 'package:btltb6/views/Bai3/SettingsScreen.dart';
import 'package:flutter/material.dart';

class Bai3HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home - Bài 3')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsScreen(),
              ),
            );
          },
          child: Text('Go to Settings'),
        ),
      ),
    );
  }
}