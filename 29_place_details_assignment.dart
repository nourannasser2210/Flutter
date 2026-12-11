// Lecture 07 | PDF pages 37
// Place Details (Assignment 7)
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('Place Details (Assignment 7)')),
      body: LayoutBuilder(builder: (context, constraints) { final image = Container(height: 230, color: Colors.blue.shade100, child: const Icon(Icons.landscape, size: 120)); final details = Padding(padding: const EdgeInsets.all(16), child: Column(children: [const ListTile(title: Text('Mountain View'), subtitle: Text('A scenic place'), trailing: Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.star, color: Colors.red), Text('41')])), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [for (final e in const [(Icons.call, 'CALL'), (Icons.near_me, 'ROUTE'), (Icons.share, 'SHARE')]) Column(children: [Icon(e.$1, color: Colors.blue), Text(e.$2)])]), const SizedBox(height: 24), const Text('A beautiful place to enjoy nature and spend time outdoors. Explore the landscape and relax with friends.') ])); return SingleChildScrollView(child: constraints.maxWidth > 600 ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: image), Expanded(child: details)]) : Column(children: [image, details])); })),
  );
}
