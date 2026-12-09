// Lecture 05_06 | PDF pages L05 30–36; L06 6–11
// Home page / Hello World
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Hello World Flutter Application',
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: const MyHomePage(title: 'Home page'),
  );
}
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: const Center(child: Text('Hello World')),
  );
}
