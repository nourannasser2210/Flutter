// Lecture 07 | PDF pages 30
// Responsive Layout
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('Responsive Layout')),
      body: LayoutBuilder(builder: (context, constraints) { if (constraints.maxWidth > 600) { return const Row(children: [Expanded(flex: 1, child: MenuPanel()), Expanded(flex: 3, child: ContentPanel())]); } return const ContentPanel(); })),
  );
}
class MenuPanel extends StatelessWidget { const MenuPanel({super.key}); @override Widget build(BuildContext context) => Container(color: Colors.blue.shade100, child: const Center(child: Text('Menu'))); }
class ContentPanel extends StatelessWidget { const ContentPanel({super.key}); @override Widget build(BuildContext context) => Container(color: Colors.green.shade100, child: const Center(child: Text('Content'))); }
