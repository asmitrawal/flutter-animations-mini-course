import 'dart:math' show pi, cos, sin;

import 'package:flutter/material.dart';

class PolygonAnimation extends StatefulWidget {
  const PolygonAnimation({super.key});

  @override
  State<PolygonAnimation> createState() => _PolygonAnimationState();
}

class _PolygonAnimationState extends State<PolygonAnimation> with TickerProviderStateMixin {
  late AnimationController _sidesController;
  late Animation _sidesAnimation;

  late AnimationController _lengthController;
  late Animation<double> _lengthAnimation;

  late AnimationController _rotationController;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    _sidesController = AnimationController(vsync: this, duration: Duration(milliseconds: 3000));
    _sidesAnimation = _sidesController.drive(IntTween(begin: 3, end: 10).chain(CurveTween(curve: Curves.easeIn)));

    _lengthController = AnimationController(vsync: this, duration: Duration(milliseconds: 3000));
    _lengthAnimation = _lengthController.drive(Tween<double>(begin: 20, end: 200).chain(CurveTween(curve: Curves.bounceInOut)));

    _rotationController = AnimationController(vsync: this, duration: Duration(milliseconds: 3000));
    _rotationAnimation = _rotationController.drive(Tween<double>(begin: 0, end: 2 * pi).chain(CurveTween(curve: Curves.easeIn)));

    _sidesController.repeat(reverse: true);
    _lengthController.repeat(reverse: true);
    _rotationController.repeat(reverse: true);
    super.initState();
  }

  @override
  void dispose() {
    _sidesController.dispose();
    _lengthController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Polygon Animation'),
        centerTitle: true,
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([_sidesController, _lengthController, _rotationController]),
          builder: (context, child) {
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..rotateX(_rotationAnimation.value)
                ..rotateY(_rotationAnimation.value)
                ..rotateZ(_rotationAnimation.value),
              child: CustomPaint(
                painter: Polygon(sides: _sidesAnimation.value),
                child: SizedBox.fromSize(size: Size.fromRadius(_lengthAnimation.value)),
              ),
            );
          },
        ),
      ),
    );
  }
}

class Polygon extends CustomPainter {
  final int sides;

  Polygon({super.repaint, required this.sides});
  @override
  void paint(Canvas canvas, Size size) {
    Path path = Path();

    final double radius = size.width / 2;
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double angle = (2 * pi) / sides;
    final List<double> angles = List.generate(sides, (i) => i * angle);

    path.moveTo(center.dx + radius * cos(0), center.dy + radius * sin(0));
    for (double theta in angles) {
      path.lineTo(center.dx + radius * cos(theta), center.dx + radius * sin(theta));
    }
    path.close();

    Paint paint = Paint()
      ..color = Colors.blue
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is Polygon && oldDelegate.sides != sides;
  }
}
