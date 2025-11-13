import 'dart:math';

import 'package:flutter/material.dart';

class TransformSquareAnimation extends StatefulWidget {
  const TransformSquareAnimation({super.key});

  @override
  State<TransformSquareAnimation> createState() => _TransformSquareAnimationState();
}

class _TransformSquareAnimationState extends State<TransformSquareAnimation> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation rotationAnimation;
  @override
  void initState() {
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 3000));
    rotationAnimation = Tween<double>(begin: 0, end: 2 * pi).animate(_controller);
    _controller.forward();
    _controller.repeat();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transform Square Animation')),
      body: Center(
        child: AnimatedBuilder(
            animation: rotationAnimation,
            builder: (context, child) {
              return Transform(
                alignment: Alignment.center,
                // angle: rotationAnimation.value,
                transform: Matrix4.identity()..rotateY(rotationAnimation.value),
                child: Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    boxShadow: [BoxShadow(offset: Offset(0, 3), spreadRadius: 1, blurRadius: 7)],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            }),
      ),
    );
  }
}
