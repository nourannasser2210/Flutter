// Lecture 08 | PDF pages 19
// Add and remove one (watch/read/select)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class Counter with ChangeNotifier { int _count = 0; int get count => _count; void increment() { _count++; notifyListeners(); } void decrement() { if (_count == 0) return; _count--; notifyListeners(); } }
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget { const MyApp({super.key}); @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(colorSchemeSeed: Colors.indigo), home: ChangeNotifierProvider<Counter>(create: (context) => Counter(), child: const CounterView())); }
class CounterView extends StatelessWidget { const CounterView({super.key}); @override Widget build(BuildContext context) { final count = context.watch<Counter>().count; final isZero = context.select<Counter, bool>((c) => c.count == 0); return Scaffold(appBar: AppBar(title: const Text('watch, read & select')), body: Center(child: ElevatedButton(onPressed: isZero ? null : () => context.read<Counter>().decrement(), child: Text('Remove one ($count)'))), floatingActionButton: FloatingActionButton(onPressed: () => context.read<Counter>().increment(), child: const Icon(Icons.add))); } }
