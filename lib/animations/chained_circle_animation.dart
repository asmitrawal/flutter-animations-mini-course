import 'dart:math';

import 'package:flutter/material.dart';

class ChainedCircleAnimation extends StatefulWidget {
  const ChainedCircleAnimation({super.key});

  @override
  State<ChainedCircleAnimation> createState() => _ChainedCircleAnimationState();
}

class _ChainedCircleAnimationState extends State<ChainedCircleAnimation> with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late Animation<double> rotationAnimation;
  late AnimationController _flipController;
  late Animation<double> flipAnimation;

  @override
  void initState() {
    _rotationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..forward();
    rotationAnimation = Tween<double>(begin: 0, end: -pi / 2).animate(CurvedAnimation(parent: _rotationController, curve: Curves.bounceOut));

    _flipController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    flipAnimation = Tween<double>(begin: 0, end: pi).animate(CurvedAnimation(parent: _flipController, curve: Curves.bounceOut));

    _rotationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        flipAnimation = Tween<double>(begin: flipAnimation.value, end: flipAnimation.value + pi).animate(CurvedAnimation(parent: _flipController, curve: Curves.bounceOut));

        _flipController.reset();
        _flipController.forward();
      }
    });

    _flipController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        rotationAnimation = Tween<double>(begin: rotationAnimation.value, end: rotationAnimation.value + -pi / 2).animate(CurvedAnimation(parent: _rotationController, curve: Curves.bounceOut));

        _rotationController.reset();
        _rotationController.forward();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _flipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chained Circle Animation')),
      body: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([rotationAnimation, flipAnimation]),
          builder: (context, child) => Transform(
            transform: Matrix4.identity()
              ..rotateZ(rotationAnimation.value)
              ..rotateY(flipAnimation.value),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipPath(
                  clipper: CircleClipper(CircleSide.left),
                  child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(color: Colors.blue),
                  ),
                ),
                ClipPath(
                  clipper: CircleClipper(CircleSide.right),
                  child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(color: Colors.yellow),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum CircleSide { left, right }

extension CircleSideExtension on CircleSide {
  Path path(Size size) {
    final Path path = Path();
    late Offset offset;
    late bool clockwise;

    switch (this) {
      case CircleSide.left:
        path.moveTo(size.width, 0);
        offset = Offset(size.width, size.height);
        clockwise = false;
        break;
      case CircleSide.right:
        offset = Offset(0, size.height);
        clockwise = true;
        break;
    }

    path.arcToPoint(offset, clockwise: clockwise, radius: Radius.circular(size.width / 2));
    path.close();
    return path;
  }
}

class CircleClipper extends CustomClipper<Path> {
  final CircleSide circleSide;
  CircleClipper(this.circleSide);

  @override
  getClip(Size size) {
    return circleSide.path(size);
  }

  @override
  bool shouldReclip(covariant CustomClipper oldClipper) {
    return true;
  }
}
