// Lecture 08 | PDF pages 20
// MultiProvider and Consumer child
import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class Counter with ChangeNotifier { int _count = 0; int get count => _count; void increment() { _count++; notifyListeners(); } void decrement() { if (_count == 0) return; _count--; notifyListeners(); } }
class CartModel extends ChangeNotifier { final List<String> _items = []; UnmodifiableListView<String> get items => UnmodifiableListView(_items); int get count => _items.length; void add(String item) { _items.add(item); notifyListeners(); } void remove(String item) { _items.remove(item); notifyListeners(); } }
class ApiService {}
void main() => runApp(MultiProvider(providers: [ChangeNotifierProvider(create: (_) => Counter()), ChangeNotifierProvider(create: (_) => CartModel()), Provider(create: (_) => ApiService())], child: const MyApp()));
class MyApp extends StatelessWidget { const MyApp({super.key}); @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(appBar: AppBar(title: const Text('MultiProvider')), body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Consumer<CartModel>(builder: (context, cart, child) => Row(mainAxisAlignment: MainAxisAlignment.center, children: [child!, Text('${cart.count} items')]), child: const FlutterLogo(size: 60)), Builder(builder: (context) => ElevatedButton(onPressed: () => context.read<CartModel>().add('Item'), child: const Text('Add item'))), Consumer<Counter>(builder: (context, counter, _) => Text('Count: ${counter.count}')), Builder(builder: (context) => ElevatedButton(onPressed: () => context.read<Counter>().increment(), child: const Text('Increment counter')))]))); }
