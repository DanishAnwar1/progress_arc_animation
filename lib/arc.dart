import 'dart:math';
import 'package:flutter/material.dart';

class MyArcPainter extends CustomPainter {
  final double? animation;
  final Color? color;
  final Gradient? gradient;

  MyArcPainter({this.color, this.animation, this.gradient});

  @override
  void paint(Canvas canvas, Size size) {
    final Size(:width, :height) = size;
    final centre = Offset(width / 2, height / 2);
    final radius = min(width, height) / 2;
    final rect = Rect.fromCircle(center: centre, radius: radius);

    // arc painter
    final arcPainter =
        Paint()
          ..strokeWidth = 18
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;

    // if gradient is null then give static "black54" color, otherwise create shader with given gradient!
    if (gradient != null) {
      arcPainter.shader = gradient!.createShader(rect);
    } else {
      arcPainter.color = Colors.black54;
    }

    // draw arc!
    canvas.drawArc(rect, degToRad(135), animation!, false, arcPainter);
  }

  // a method to convert degree into radians!
  double degToRad(double deg) {
    return deg * pi / 180;
  }

  @override
  bool shouldRepaint(MyArcPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.color != color ||
      oldDelegate.gradient != gradient;

  @override
  bool shouldRebuildSemantics(MyArcPainter oldDelegate) => false;
}
