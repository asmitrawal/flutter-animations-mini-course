import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange[900],
      body: ListView(
        children: List.generate(
          7,
          (index) => ListTile(title: Text("User $index")),
        ),
      ),
    );
  }
}
