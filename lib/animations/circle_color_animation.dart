import 'dart:math' as math;

import 'package:flutter/material.dart';

class CircleColorAnimation extends StatefulWidget {
  const CircleColorAnimation({super.key});

  @override
  State<CircleColorAnimation> createState() => _CircleColorAnimationState();
}

class _CircleColorAnimationState extends State<CircleColorAnimation> with SingleTickerProviderStateMixin {
  getRandomColor() => Color(0xFF000000 + math.Random().nextInt(0x00FFFFFF));
  getRandomDimension() => math.Random().nextInt(300).toDouble();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Circle Color Animation'),
        centerTitle: true,
      ),
      body: Center(
        child: ClipPath(
          clipper: CircularClipper(),
          child: TweenAnimationBuilder(
            tween: Tween<double>(begin: getRandomDimension(), end: getRandomDimension()),
            onEnd: () => setState(() {}),
            duration: const Duration(milliseconds: 700),
            builder: (context, value, child) => Container(
              width: value,
              height: value,
              decoration: BoxDecoration(color: Colors.blue),
            ),
          ),
        ),
      ),
    );
  }
}

class CircularClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.addOval(Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: size.width / 2));
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
