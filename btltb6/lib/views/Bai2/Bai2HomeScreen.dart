import 'package:flutter/material.dart';

class Bai2HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<Bai2HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  void _goToProfile() {
    if (_formKey.currentState!.validate()) {
      String username = _controller.text;

      Navigator.pushNamed(
        context,
        '/profile',
        arguments: username,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: 'Enter username',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Username cannot be empty';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _goToProfile,
                child: Text('Go to Profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
