import 'dart:math';

import 'package:flutter/material.dart';
import 'package:playground/animations/drawer_animation/child_widget.dart';
import 'package:playground/animations/drawer_animation/drawer_widget.dart';
import 'package:vector_math/vector_math_64.dart';

class DrawerAnimation extends StatefulWidget {
  const DrawerAnimation({super.key});

  @override
  State<DrawerAnimation> createState() => _DrawerAnimationState();
}

class _DrawerAnimationState extends State<DrawerAnimation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Transform(
            alignment: Alignment.centerRight,
            transform: Matrix4.identity()
              ..translate(Vector3(MediaQuery.sizeOf(context).width, 0, 0))
              ..rotateY(pi / 2),
            child: DrawerWidget(),
          ),
          Transform(
            transform: Matrix4.identity(),
            child: ChildWidget(),
          ),
        ],
      ),
    );
  }
}
