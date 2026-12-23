import 'package:flutter/material.dart';

class PositionZonesPainter extends CustomPainter {
  final List<String> highlightedPositions;

  PositionZonesPainter({required this.highlightedPositions});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.lightGreenAccent.withOpacity(0.25)
      ..style = PaintingStyle.fill;

    // Desenha uma região usando coordenadas normalizadas.
    void drawZone(
      String position,
      double left,
      double top,
      double right,
      double bottom,
    ) {
      if (!highlightedPositions.contains(position)) return;

      final rect = Rect.fromLTRB(
        size.width * left,
        size.height * top,
        size.width * right,
        size.height * bottom,
      );

      canvas.drawRect(rect, paint);
    }

    // REGIÃO DEFENSIVA
    drawZone('LE', 0.00, 0.67, 0.20, 1.00);
    drawZone('LD', 0.85, 0.67, 1.00, 1.00);

    // ZAG: dividida para respeitar a região do goleiro.
    drawZone('ZAG', 0.20, 0.67, 0.85, 0.88);
    drawZone('ZAG', 0.20, 0.88, 0.35, 1.00);
    drawZone('ZAG', 0.65, 0.88, 0.85, 1.00);
    // GOLEIRO
    drawZone('GOL', 0.35, 0.88, 0.65, 1.00);

    // REGIÃO DO MEIO-CAMPO
    drawZone('ME', 0.00, 0.33, 0.18, 0.67);
    drawZone('MD', 0.85, 0.33, 1.00, 0.67);
    drawZone('VOL', 0.18, 0.50, 0.85, 0.67);
    drawZone('MC', 0.18, 0.33, 0.85, 0.50);

    // REGIÃO OFENSIVA
    drawZone('PE', 0.00, 0.00, 0.20, 0.33);
    drawZone('PD', 0.85, 0.00, 1.00, 0.33);
    drawZone('CA', 0.20, 0.00, 0.85, 0.20);
    drawZone('SA', 0.20, 0.20, 0.85, 0.25);
    drawZone('MEI', 0.20, 0.25, 0.85, 0.33);
  }

  @override
  bool shouldRepaint(covariant PositionZonesPainter oldDelegate) {
    return oldDelegate.highlightedPositions != highlightedPositions;
  }
}
