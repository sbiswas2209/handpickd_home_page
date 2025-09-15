import 'package:flutter/cupertino.dart';

class HomeCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    
    path.moveTo(size.width * 0.0226, size.height * 0.034);
    path.cubicTo(
      size.width * 0.0601,
      size.height * -0.0147,
      size.width * 0.9232,
      size.height * -0.0078,
      size.width * 0.9723,
      size.height * 0.034,
    );
    path.cubicTo(
      size.width * 1.0214,
      size.height * 0.0757,
      size.width * 0.9948,
      size.height * 0.9327,
      size.width * 0.9723,
      size.height * 0.9675,
    );
    path.cubicTo(
      size.width * 0.9498,
      size.height * 1.0023,
      size.width * 0.0442,
      size.height * 1.0186,
      size.width * 0.0226,
      size.height * 0.9675,
    );
    path.cubicTo(
      size.width * 0.0010,
      size.height * 0.9164,
      size.width * -0.0161,
      size.height * 0.0828,
      size.width * 0.0226,
      size.height * 0.034,
    );
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
