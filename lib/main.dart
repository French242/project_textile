import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/textile_provider.dart';
import 'screens/textile_list_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TextileProvider(),
      child: const TextileApp(),
    ),
  );
}

class TextileApp extends StatelessWidget {
  const TextileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Textile Manager',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: TextileListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
