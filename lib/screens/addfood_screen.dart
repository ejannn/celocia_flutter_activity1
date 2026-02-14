import 'package:flutter/material.dart';

class AddfoodScreen extends StatefulWidget {
  const AddfoodScreen({super.key});

  @override
  State<AddfoodScreen> createState() => _AddfoodScreenState();
}

class _AddfoodScreenState extends State<AddfoodScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Food')),
      body: const Center(
        child: Text(
          'This is the Add Food Screen',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
