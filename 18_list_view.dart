// Lecture 07 | PDF pages 29
// ListView builder
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('ListView builder')),
      body: ListView.builder(itemCount: products.length, itemBuilder: (context, index) => ListTile(leading: const Icon(Icons.shopping_cart), title: Text(products[index].name), subtitle: Text('\$${products[index].price}')))),
  );
}
class Product { const Product(this.name, this.price); final String name; final int price; }
const products = [Product('Laptop', 800), Product('Phone', 500), Product('Headphones', 70), Product('Mouse', 25), Product('Keyboard', 40)];
