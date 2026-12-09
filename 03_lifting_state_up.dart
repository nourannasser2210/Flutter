// Lecture 08 | PDF pages 12
// Add button updates parent count
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(appBar: AppBar(title: const Text('Lifting State Up')), body: Center(child: const Parent()))));
class Parent extends StatefulWidget { const Parent({super.key}); @override State<Parent> createState() => _ParentState(); }
class _ParentState extends State<Parent> { int _count = 0; void _increment() => setState(() => _count++); @override Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [CountLabel(count: _count), AddButton(onPressed: _increment)]); }
class CountLabel extends StatelessWidget { const CountLabel({super.key, required this.count}); final int count; @override Widget build(BuildContext context) => Text('Count: $count'); }
class AddButton extends StatelessWidget { const AddButton({super.key, required this.onPressed}); final VoidCallback onPressed; @override Widget build(BuildContext context) => ElevatedButton(onPressed: onPressed, child: const Text('Add')); }
