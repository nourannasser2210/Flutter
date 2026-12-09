// Lecture 07 | PDF pages 33–35
// Profile Card
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
    home: Scaffold(appBar: AppBar(title: const Text('Profile Card')),
      body: Center(child: const Padding(padding: EdgeInsets.all(8), child: ProfileCard()))),
  );
}
class ProfileCard extends StatelessWidget {
 const ProfileCard({super.key});
 @override Widget build(BuildContext context) => Card(elevation: 4, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), child: Padding(padding: const EdgeInsets.all(16), child: Column(mainAxisSize: MainAxisSize.min, children: [_header(), const Divider(height: 24), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_stat('120', 'Posts'), _stat('4.5K', 'Followers'), _stat('310', 'Following')])])));
 Widget _header() => const Row(children: [CircleAvatar(radius: 30, child: Icon(Icons.person)), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Sara Ahmed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text('Mobile Developer', overflow: TextOverflow.ellipsis)]))]);
 Widget _stat(String value, String label) => Column(mainAxisSize: MainAxisSize.min, children: [Text(value, style: const TextStyle(fontWeight: FontWeight.bold)), Text(label, style: const TextStyle(color: Colors.grey))]);
}
