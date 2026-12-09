// Lecture 07 | PDF pages 19–20
// OverflowBox Widget
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('OverflowBox Widget')),
      body: Center(child: Container(height: 50, width: 50, color: Colors.red, child: OverflowBox(minHeight: 70, maxHeight: 70, minWidth: 70, maxWidth: 70, child: Container(height: 50, width: 50, color: Colors.blue))))),
  );
}
