// Lecture 07 | PDF pages 22
// Row and Column
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('Row and Column')),
      body: const Column(children: [Text('Rating'), Row(children: [Icon(Icons.star), Icon(Icons.star), Icon(Icons.star)])])),
  );
}
