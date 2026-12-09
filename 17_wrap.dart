// Lecture 07 | PDF pages 28
// Wrap
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('Wrap')),
      body: Center(child: const SizedBox(width: 280, child: Wrap(spacing: 8, runSpacing: 4, children: [Chip(label: Text('Flutter')), Chip(label: Text('Dart')), Chip(label: Text('Firebase')), Chip(label: Text('REST API')), Chip(label: Text('SQLite'))])))),
  );
}
