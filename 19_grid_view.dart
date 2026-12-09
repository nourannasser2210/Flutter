// Lecture 07 | PDF pages 29
// GridView count
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('GridView count')),
      body: GridView.count(crossAxisCount: 2, mainAxisSpacing: 8, crossAxisSpacing: 8, children: List.generate(6, (i) => Card(child: Center(child: Text('Item $i')))))),
  );
}
