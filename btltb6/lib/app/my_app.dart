
import 'package:btltb6/views/Bai1/AboutScreen.dart';
import 'package:btltb6/views/Bai1/Bai1HomeScreen.dart';
import 'package:btltb6/views/Bai2/Bai2HomeScreen.dart';
import 'package:btltb6/views/Bai2/ProfileScreen.dart';
import 'package:btltb6/views/Bai3/Bai3HomeScreen.dart';
import 'package:btltb6/views/Bai4/Bai4HomeScreen.dart';
import 'package:btltb6/views/Bai5/Bai5HomeScreen.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo App',

      // Route mặc định
      initialRoute: '/',

      // Khai báo Named Routes
      routes: {

        //bai1
        // '/': (context) => Bai1HomeScreen(),
        '/about': (context) => AboutScreen(),

        //bai2
        // '/': (context) => Bai2HomeScreen(),
        '/profile': (context) => ProfileScreen(),

        //bai3
        // '/': (context) => Bai3HomeScreen(),

        //bai4
        // '/': (context) => Bai4HomeScreen(),

        //bai5
        '/': (context) => Bai5HomeScreen(),



      },
    );
  }
}