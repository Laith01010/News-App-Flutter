import 'package:flutter/material.dart';
import 'package:news_app12/page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Page1(), debugShowCheckedModeBanner: false);
  }
}
