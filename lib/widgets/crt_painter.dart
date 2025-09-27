import 'package:flutter/material.dart';
import 'dart:math';

class CRTLinesPainter extends CustomPainter {
  final double progress;
  final Random random = Random();

  CRTLinesPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.greenAccent.withOpacity(0.15)
      ..strokeWidth = 2;

    const lineSpacing = 4.0;

    for (double y = 0; y < size.height; y += lineSpacing) {
      double flicker = 0.1 + 0.2 * random.nextDouble();
      paint.color = Colors.greenAccent.withOpacity(flicker);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CRTLinesPainter oldDelegate) => true;
}
