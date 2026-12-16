import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:futzera_app/app/core/ui/app_colors.dart';

class SoccerField extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.inversePrimary
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final paintFill = Paint()
      ..color = AppColors.inversePrimary
      ..style = PaintingStyle.fill;

    final baixoPontoPenalt = Offset(size.width * 1 / 2, size.height - 55);
    final baixorect = Rect.fromCircle(
      center: baixoPontoPenalt,
      radius: math.pi * 15,
    );
    final double baixoanguloInicial = 213 * math.pi / 180;
    final double anguloVarredura = 115 * math.pi / 180;

    final altoPontoPenalt = Offset(size.width * 1 / 2, 55);
    final altorect = Rect.fromCircle(
      center: altoPontoPenalt,
      radius: math.pi * 15,
    );
    final double altoanguloInicial = 31 * math.pi / 180;
    final double altoanguloVarredura = 118 * math.pi / 180;

    // linha horizontal central do campo.
    canvas.drawLine(
      Offset(10, size.height / 2),
      Offset(size.width - 10, size.height / 2),
      paint,
    );

    // Círculo central usando o tamanho relativo
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width * 0.13,
      paint,
    );

    // marca cental do meio de campo.
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width * 0.007,
      paintFill,
    );

    // linha lateral esquerda.
    canvas.drawLine(Offset(10, 10), Offset(10, size.height - 10), paint);

    // linha de fundo superior.
    canvas.drawLine(Offset(10, 10), Offset(size.width - 10, 10), paint);

    // linha lateral direita.
    canvas.drawLine(
      Offset(size.width - 10, 10),
      Offset(size.width - 10, size.height - 10),
      paint,
    );

    // linha de fundo inferior
    canvas.drawLine(
      Offset(10, size.height - 10),
      Offset(size.width - 10, size.height - 10),
      paint,
    );

    // linha lateral esquerda (grande area inferior).
    canvas.drawLine(
      Offset(size.width * 2 / 10, size.height - 10),
      Offset(size.width * 2 / 10, size.height - 80),
      paint,
    );

    // linha horizontal (grande area inferior).
    canvas.drawLine(
      Offset(size.width * 2 / 10, size.height - 80),
      Offset(size.width * 8 / 10, size.height - 80),
      paint,
    );

    // linha lateral direita (grande area inferior).
    canvas.drawLine(
      Offset(size.width * 8 / 10, size.height - 10),
      Offset(size.width * 8 / 10, size.height - 80),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 2 / 10, 10),
      Offset(size.width * 2 / 10, 80),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 2 / 10, 80),
      Offset(size.width * 8 / 10, 80),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 8 / 10, 80),
      Offset(size.width * 8 / 10, 10),
      paint,
    );

    // marca do penalti baixo
    canvas.drawCircle(
      Offset(size.width * 1 / 2, size.height - 55),
      size.width * 0.0070,
      paintFill,
    );

    // marca do penalti cima
    canvas.drawCircle(
      Offset(size.width * 1 / 2, 55),
      size.width * 0.0070,
      paintFill,
    );

    canvas.drawLine(
      Offset(size.width * 8 / 20, 10),
      Offset(size.width * 8 / 20, 2),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 12 / 20, 10),
      Offset(size.width * 12 / 20, 2),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 8 / 20, 2),
      Offset(size.width * 12 / 20, 2),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 8 / 20, size.height - 10),
      Offset(size.width * 8 / 20, size.height - 2),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 12 / 20, size.height - 10),
      Offset(size.width * 12 / 20, size.height - 2),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 8 / 20, size.height - 2),
      Offset(size.width * 12 / 20, size.height - 2),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 7 / 20, size.height - 35),
      Offset(size.width * 7 / 20, size.height - 10),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 13 / 20, size.height - 35),
      Offset(size.width * 13 / 20, size.height - 10),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 7 / 20, size.height - 35),
      Offset(size.width * 13 / 20, size.height - 35),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 7 / 20, 35),
      Offset(size.width * 7 / 20, 10),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 13 / 20, 35),
      Offset(size.width * 13 / 20, 10),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 7 / 20, 35),
      Offset(size.width * 13 / 20, 35),
      paint,
    );

    canvas.drawArc(
      baixorect,
      baixoanguloInicial,
      anguloVarredura,
      false,
      paint,
    );
    canvas.drawArc(
      altorect,
      altoanguloInicial,
      altoanguloVarredura,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
