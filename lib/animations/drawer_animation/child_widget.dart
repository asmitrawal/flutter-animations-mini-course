import 'package:flutter/material.dart';

class ChildWidget extends StatelessWidget {
  const ChildWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[900],
      appBar: AppBar(
        title: Text("Hello World!"),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 2,
      ),
      body: ListView(),
    );
  }
}
