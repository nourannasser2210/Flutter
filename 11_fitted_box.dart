// Lecture 07 | PDF pages 16–17
// FittedBox Widget
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.green, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('FittedBox Widget')),
      body: Center(child: FittedBox(fit: BoxFit.contain, child: Row(children: [Container(child: const Icon(Icons.computer, size: 160)), Container(child: const Text('This is a widget'))])))),
  );
}
