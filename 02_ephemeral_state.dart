// Lecture 08 | PDF pages 9
// Peter / John toggle
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(appBar: AppBar(title: const Text('Ephemeral State')), body: Center(child: const MyHomepage()))));
class MyHomepage extends StatefulWidget { const MyHomepage({super.key}); @override State<MyHomepage> createState() => _MyHomepageState(); }
class _MyHomepageState extends State<MyHomepage> { String _name = 'Peter'; @override Widget build(BuildContext context) => ElevatedButton(onPressed: () { setState(() { _name = _name == 'Peter' ? 'John' : 'Peter'; }); }, child: Text(_name)); }
