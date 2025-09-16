import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AddThread extends StatelessWidget {
  const AddThread({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AddThread"),),
      body: const Center(
        child: Text("AddThread Page"),
      ),
    );
  }
}