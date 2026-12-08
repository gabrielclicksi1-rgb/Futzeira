import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:futzera_app/app/core/ui/app_colors.dart';
import 'package:futzera_app/app/core/ui/app_spacing.dart';
import 'package:futzera_app/app/core/ui/widget/home_header.dart';
import 'package:get/get.dart';
import './clipboard_controller.dart';

class TacticalSlot {
  final String role;
  final double nx; // 0.0 (esquerda) -> 1.0 (direita)
  final double ny; // 0.0 (topo/ataque) -> 1.0 (baixo/gol)

  const TacticalSlot({
    required this.role,
    required this.nx,
    required this.ny,
  });
}

class TacticalFormations {
  static const Map<String, List<TacticalSlot>> formations = {
    '4-3-3': [
      TacticalSlot(role: 'GOL', nx: 0.50, ny: 0.89),
      TacticalSlot(role: 'LAT', nx: 0.16, ny: 0.74),
      TacticalSlot(role: 'ZAG', nx: 0.38, ny: 0.77),
      TacticalSlot(role: 'ZAG', nx: 0.62, ny: 0.77),
      TacticalSlot(role: 'LAT', nx: 0.84, ny: 0.74),
      TacticalSlot(role: 'VOL', nx: 0.50, ny: 0.58),
      TacticalSlot(role: 'MEI', nx: 0.30, ny: 0.44),
      TacticalSlot(role: 'MEI', nx: 0.70, ny: 0.44),
      TacticalSlot(role: 'PE', nx: 0.20, ny: 0.22),
      TacticalSlot(role: 'ATA', nx: 0.50, ny: 0.15),
      TacticalSlot(role: 'PD', nx: 0.80, ny: 0.22),
    ],
    '4-4-2': [
      TacticalSlot(role: 'GOL', nx: 0.50, ny: 0.89),
      TacticalSlot(role: 'LAT', nx: 0.16, ny: 0.74),
      TacticalSlot(role: 'ZAG', nx: 0.38, ny: 0.77),
      TacticalSlot(role: 'ZAG', nx: 0.62, ny: 0.77),
      TacticalSlot(role: 'LAT', nx: 0.84, ny: 0.74),
      TacticalSlot(role: 'ME', nx: 0.16, ny: 0.50),
      TacticalSlot(role: 'VOL', nx: 0.38, ny: 0.54),
      TacticalSlot(role: 'VOL', nx: 0.62, ny: 0.54),
      TacticalSlot(role: 'MD', nx: 0.84, ny: 0.50),
      TacticalSlot(role: 'SA', nx: 0.35, ny: 0.20),
      TacticalSlot(role: 'ATA', nx: 0.65, ny: 0.20),
    ],
  };
}

class ClipboardPage extends GetView<ClipboardController> {
  const ClipboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final double horizontalPadding = AppSpacing.pageMargin * 2;
                final double maxFieldWidth =
                    (constraints.maxWidth - horizontalPadding).clamp(
                  240.0,
                  420.0,
                );
            
                double larguraDisponivel;
                if (constraints.maxWidth >= 600) {
                  larguraDisponivel = math.min(400.0, maxFieldWidth);
                } else if (constraints.maxWidth >= 470) {
                  larguraDisponivel = math.min(
                    constraints.maxWidth * 0.60,
                    maxFieldWidth,
                  );
                } else {
                  larguraDisponivel = maxFieldWidth;
                }
            
                // Mantém a altura sempre proporcional à largura do campo
                final double alturaDisponivel = larguraDisponivel * 1.25;
            
                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.pageMargin,
                      vertical: AppSpacing.md,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 52),
                        SizedBox(
                          width: larguraDisponivel,
                          height: alturaDisponivel,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceLowest,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                
                              ),
                              Positioned.fill(
                                child: CustomPaint(painter: Campo()),
                              ),
                              // >>> AQUI ESTÁ O BLOCO INSERIDO PARA ARRASTAR <<<
                              Obx(() {
                                return Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    for (int i = 0;
                                        i < controller.activeSlots.length;
                                        i++) ...[
                                      Builder(
                                        builder: (context) {
                                          final slot = controller.activeSlots[i];
            
                                          return Positioned(
                                            left: larguraDisponivel * slot.nx,
                                            top: alturaDisponivel * slot.ny,
                                            child: FractionalTranslation(
                                              translation:
                                                  const Offset(-0.5, -0.35),
                                              child: GestureDetector(
                                                behavior:
                                                    HitTestBehavior.opaque,
                                                onPanUpdate: (details) {
                                                  controller.movePlayer(
                                                    i,
                                                    details.delta.dx,
                                                    details.delta.dy,
                                                    larguraDisponivel,
                                                    alturaDisponivel,
                                                  );
                                                },
                                                child: MouseRegion(
                                                  cursor:
                                                      SystemMouseCursors.grab,
                                                  child: PlayerWidget(
                                                    playerName: slot.name,
                                                    playerNumber: slot.number,
                                                    playerPosition: slot.role,
                                                    fiedWidth: larguraDisponivel,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ],
                                );
                              }),
                              // >>> FIM DO BLOCO INSERIDO <<<
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            HomeHeader(
              topName: 'Prancheta',
              playerName: 'User Name',
              level: 14,
              rating: 84,
              onProfileTap: () {
                // TODO: navegar para a página de perfil.
              },
            ),
          ],
        ),
      ),
    );
  }
}

class Campo extends CustomPainter {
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

class PlayerWidget extends StatelessWidget {
  final String playerName;
  final String playerNumber;
  final String playerPosition;
  final double fiedWidth;

  const PlayerWidget({
    super.key,
    required this.playerName,
    required this.playerNumber,
    required this.playerPosition,
    required this.fiedWidth,
  });

  @override
  Widget build(BuildContext context) {
    final double fontSizePosition = (fiedWidth * 0.020).clamp(8.0, 13.0);
    final double sizePosition = (fiedWidth * 0.028).clamp(8.0, 13.0);
    final double fontSizeName = (fiedWidth * 0.025).clamp(8.0, 13.0);
    final double fontSizeNumber = (fiedWidth * 0.028).clamp(8.0, 13.0);
    final String overAll = "84"; // Variavel teste para visualização
    // precisa implementar Overall no PlayerWidget.
    return Column(
       mainAxisSize: MainAxisSize.min,
      children: [
        SafeArea(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                   color: AppColors.goldContainer,
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  radius: fiedWidth * 0.050,
                  backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwjK5A1FfvsuON0qiuZ9S0xaFb2LnwSEvd6nq-uKsx4exfgzCozwbC0uI&s=10',),
                  
                ),
              ),
              
              // posição do jogador.
              Positioned(
                right:sizePosition * 3 ,
                top:sizePosition * 2.5,
                child: Container(
                  width: fontSizeNumber * 1.8,
                  height: fontSizeNumber * 1.2,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      playerPosition,
                      style: TextStyle(color: Colors.cyanAccent, fontSize: fontSizePosition, fontWeight: FontWeight.bold ),
                    ),
                  ),
                ),
              ),
          
               //overAll do jogador 
               Positioned(
                left: sizePosition * 3,
                top: sizePosition * 2.3,
                child: Container(
                  width: fontSizeNumber * 1.8,
                  height: fontSizeNumber * 1.4,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      overAll,
                      style: TextStyle(color: AppColors.primary, fontSize: fontSizeNumber, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
          
          
              //numero do jogador
              Positioned(
                right: sizePosition * 2.8,
                bottom: sizePosition * 2.8,
                child: Container(
                  width: fontSizeNumber * 1.8,
                  height: fontSizeNumber * 1.4,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      playerNumber,
                      style: TextStyle(color: AppColors.gold, fontSize: fontSizeNumber, fontWeight: FontWeight(900)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // nome do jogador
          Text(
              playerName,
              style: TextStyle(color: Colors.white, fontSize:fontSizeName),
            ),
      ],
    );
  }
}