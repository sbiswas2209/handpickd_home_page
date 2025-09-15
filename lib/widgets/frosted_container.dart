import 'dart:ui';

import 'package:flutter/material.dart';

class FrostedContainer extends StatelessWidget {
  final double width;
  final double height;
  final BoxDecoration? decoration;
  final Widget? child;

  const FrostedContainer({
    super.key,
    this.width = 200,
    this.height = 200,
    this.decoration,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: width,
          height: height,
          decoration:
              (decoration ??
                      BoxDecoration(borderRadius: BorderRadius.circular(16)))
                  .copyWith(color: Colors.black.withAlpha(40)),
          child: child,
        ),
      ),
    );
  }
}
