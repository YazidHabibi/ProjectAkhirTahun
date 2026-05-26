import 'package:flutter/material.dart';
import 'package:projectakhir/ProjectAkhir/navbar.dart';
import 'package:projectakhir/ProjectAkhir/doapage.dart';
import 'package:projectakhir/ProjectAkhir/homepage.dart';
import 'package:projectakhir/ProjectAkhir/waktuholatpage.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Doaku',
      theme: ThemeData(
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MainNavigation(),
    );
  }
}
