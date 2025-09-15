import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StrikethroughPainter extends CustomPainter {
  final String text;
  final TextStyle textStyle;
  final double angleInDegrees;
  final Color? strikeThroughColor;

  StrikethroughPainter({
    required this.text,
    required this.textStyle,
    required this.angleInDegrees,
    this.strikeThroughColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    final startX = 6.h;
    final startY = textPainter.height * 0.75;

    final angleInRadians = angleInDegrees * (3.14159265 / 180);

    final lineLength = textPainter.width * 1.2;
    final endX = startX + lineLength * cos(angleInRadians);
    final endY = startY + lineLength * sin(angleInRadians);

    final paint = Paint()
      ..color = strikeThroughColor ?? Colors.black
      ..strokeWidth = 2;

    canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);
  }

  @override
  bool shouldRepaint(StrikethroughPainter oldDelegate) {
    return oldDelegate.text != text ||
        oldDelegate.textStyle != textStyle ||
        oldDelegate.angleInDegrees != angleInDegrees;
  }
}
