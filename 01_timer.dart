// Lecture 08 | PDF pages 6
// Timer: seconds increase automatically
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(appBar: AppBar(title: const Text('Timer')), body: Center(child: const TimerPage()))));
class TimerPage extends StatefulWidget { const TimerPage({super.key}); @override State<TimerPage> createState() => _TimerPageState(); }
class _TimerPageState extends State<TimerPage> { late final Timer _timer; int _seconds = 0; @override void initState() { super.initState(); _timer = Timer.periodic(const Duration(seconds: 1), (_) { setState(() => _seconds++); }); } @override void dispose() { _timer.cancel(); super.dispose(); } @override Widget build(BuildContext context) => Center(child: Text('$_seconds s')); }
