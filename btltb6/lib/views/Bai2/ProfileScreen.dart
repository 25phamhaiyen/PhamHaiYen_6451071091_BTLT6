import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Nhận dữ liệu từ route
    final username =
        ModalRoute.of(context)?.settings.arguments as String?;

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
      ),
      body: Center(
        child: Text(
          username != null ? 'Hello, $username' : 'No username provided',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
