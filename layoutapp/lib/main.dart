import 'package:flutter/material.dart';

// import semua file praktikum
import 'praktikum1_1_column.dart';
import 'praktikum1_2_row.dart';
import 'praktikum1_3_spacing.dart';
import 'praktikum1_4_container.dart';
import 'praktikum1_5_expanded.dart';
import 'praktikum1_6_mini_project.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Layout Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 1 - Layout Flutter'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          menuButton(
            context,
            'Praktikum 1.1 - Column',
            const Praktikum11Column(),
          ),
          menuButton(
            context,
            'Praktikum 1.2 - Row',
            const Praktikum12Row(),
          ),
          menuButton(
            context,
            'Praktikum 1.3 - Spacing',
            const Praktikum13Spacing(),
          ),
          menuButton(
            context,
            'Praktikum 1.4 - Container',
            const Praktikum14Container(),
          ),
          menuButton(
            context,
            'Praktikum 1.5 - Expanded',
            const Praktikum15Expanded(),
          ),
          menuButton(
            context,
            'Praktikum 1.6 - Mini Project',
            const Praktikum16MiniProject(),
          ),
        ],
      ),
    );
  }

  Widget menuButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(16),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        child: Text(title),
      ),
    );
  }
}
