// Lecture 08 | PDF pages 13–18
// Provider Counter (press +)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class Counter with ChangeNotifier { int _count = 0; int get count => _count; void increment() { _count++; notifyListeners(); } void decrement() { if (_count == 0) return; _count--; notifyListeners(); } }
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget { const MyApp({super.key}); @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(colorSchemeSeed: Colors.indigo), home: ChangeNotifierProvider<Counter>(create: (context) => Counter(), child: const CounterView())); }
class CounterView extends StatelessWidget { const CounterView({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Provider Counter')), body: Center(child: Consumer<Counter>(builder: (context, counter, child) => Text('Count: ${counter.count}', style: Theme.of(context).textTheme.headlineMedium))), floatingActionButton: FloatingActionButton(onPressed: () => context.read<Counter>().increment(), child: const Icon(Icons.add))); }
