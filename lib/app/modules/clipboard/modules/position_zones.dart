import 'package:flutter/material.dart';

class PositionZone {
  final double nx;
  final double ny;
  final double nw;
  final double nh;

  const PositionZone({
    required this.nx,
    required this.ny,
    required this.nw,
    required this.nh,
  });
}

class PositionZonesPainter extends CustomPainter {
  final List<PositionZone> zones;

  PositionZonesPainter({
    required this.zones,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green.withOpacity(0.25)
      ..style = PaintingStyle.fill;

    for (final zone in zones) {
      final rect = Rect.fromLTWH(
        size.width * zone.nx,
        size.height * zone.ny,
        size.width * zone.nw,
        size.height * zone.nh,
      );

      canvas.drawRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant PositionZonesPainter oldDelegate) {
    return oldDelegate.zones != zones;
  }
}