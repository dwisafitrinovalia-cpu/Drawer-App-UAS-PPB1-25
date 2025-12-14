import 'package:flutter/material.dart';
import 'scaffold/scaffold-page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'UAS PPB1 25',
      debugShowCheckedModeBanner: false,
      home: ScaffoldPage(),
    );
  }
}
