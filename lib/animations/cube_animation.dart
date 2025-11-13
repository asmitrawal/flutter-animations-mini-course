import 'dart:math';

import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' show Vector3;

class CubeAnimation extends StatefulWidget {
  const CubeAnimation({super.key});

  @override
  State<CubeAnimation> createState() => _CubeAnimationState();
}

class _CubeAnimationState extends State<CubeAnimation> with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _controller2;
  late AnimationController _controller3;
  late Animation animation;
  late Animation animation2;
  late Animation animation3;

  @override
  void initState() {
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 10000))..repeat();
    _controller2 = AnimationController(vsync: this, duration: const Duration(milliseconds: 20000))..repeat();
    _controller3 = AnimationController(vsync: this, duration: const Duration(milliseconds: 30000))..repeat();
    animation = Tween(begin: 0.0, end: 2 * pi).animate(_controller);
    animation2 = Tween(begin: 0.0, end: 2 * pi).animate(_controller2);
    animation3 = Tween(begin: 0.0, end: 2 * pi).animate(_controller3);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _controller
      ..reset()
      ..repeat();

    _controller2
      ..reset()
      ..repeat();

    _controller3
      ..reset()
      ..repeat();

    return Scaffold(
      appBar: AppBar(title: const Text('Cube Animation'),centerTitle: true),
      body: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([
            animation,
            animation2,
            animation3,
          ]),
          builder: (context, child) => Transform(
            transform: Matrix4.identity()
              ..rotateX(animation.value)
              ..rotateY(animation2.value)
              ..rotateZ(animation3.value),
            alignment: Alignment.centerRight,
            child: Stack(
              children: [
                // left
                Transform(
                  transform: Matrix4.identity()..rotateY(-pi / 2),
                  alignment: Alignment.centerLeft,
                  child: cubeSide(color: Colors.brown),
                ),

                //right
                Transform(
                  transform: Matrix4.identity()..rotateY(pi / 2),
                  alignment: Alignment.centerRight,
                  child: cubeSide(color: Colors.yellow),
                ),

                //top
                Transform(
                  transform: Matrix4.identity()..rotateX(pi / 2),
                  alignment: Alignment.topCenter,
                  child: cubeSide(color: Colors.pink),
                ),

                //bottom
                Transform(
                  transform: Matrix4.identity()..rotateX(-pi / 2),
                  alignment: Alignment.bottomCenter,
                  child: cubeSide(color: Colors.orange),
                ),

                //back
                Transform(
                  transform: Matrix4.identity()..translate(Vector3(0, 0, 100)),
                  child: cubeSide(color: Colors.blue),
                ),

                //front
                Transform(
                  transform: Matrix4.identity(),
                  child: cubeSide(color: Colors.purple),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget cubeSide({required Color color}) {
  return Container(
    height: 100,
    width: 100,
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(0)),
  );
}
