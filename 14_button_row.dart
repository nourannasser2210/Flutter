// Lecture 07 | PDF pages 7, 24
// Button Row
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('Button Row')),
      body: Center(child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_buildButton(Colors.blue, Icons.call, 'CALL'), _buildButton(Colors.blue, Icons.near_me, 'ROUTE'), _buildButton(Colors.blue, Icons.share, 'SHARE')]))),
  );
}
Column _buildButton(Color color, IconData icon, String text) => Column(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: color), Container(margin: const EdgeInsets.only(top: 8), child: Text(text, style: TextStyle(fontSize: 12, color: color)))]);
