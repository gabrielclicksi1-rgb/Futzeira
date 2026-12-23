import 'dart:math' as math;

import 'package:futzera_app/app/core/ui/widget/container_defaut.dart';
import 'package:futzera_app/app/modules/clipboard/models/clipboard_models.dart';
import 'package:futzera_app/app/modules/clipboard/modules/player_widget.dart';
import 'package:futzera_app/app/modules/clipboard/modules/soccer_field.dart';
import 'package:flutter/material.dart';
import 'package:futzera_app/app/core/ui/app_colors.dart';
import 'package:futzera_app/app/core/ui/app_spacing.dart';
import 'package:get/get.dart';
import './clipboard_controller.dart';
import 'package:futzera_app/app/modules/clipboard/modules/position_zones.dart';

class ClipboardPage extends GetView<ClipboardController> {
  const ClipboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: FormationSelector(controller: controller),
            ),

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
                final double alturaDisponivel = larguraDisponivel * 1.35;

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
                                child: CustomPaint(painter: SoccerField()),
                              ),

                              Obx(() {
                                return Positioned.fill(
                                  child: CustomPaint(
                                    painter: PositionZonesPainter(
                                      highlightedPositions: controller
                                          .highlightedPositons
                                          .toList(),
                                    ),
                                  ),
                                );
                              }),

                              // >>> AQUI ESTÁ O BLOCO INSERIDO PARA ARRASTAR <<<
                              Obx(() {
                                return Stack(
                                  clipBehavior: Clip.none,
                                  fit: StackFit.expand,
                                  children: [
                                    for (
                                      int i = 0;
                                      i < controller.activeSlots.length;
                                      i++
                                    ) ...[
                                      Builder(
                                        builder: (context) {
                                          final slot =
                                              controller.activeSlots[i];

                                          return Positioned(
                                            left: larguraDisponivel * slot.nx,
                                            top: alturaDisponivel * slot.ny,
                                            child: FractionalTranslation(
                                              translation: const Offset(
                                                -0.5,
                                                -0.35,
                                              ),
                                              child: GestureDetector(
                                                behavior:
                                                    HitTestBehavior.opaque,

                                                onPanStart: (_) {
                                                  controller.startDragging(i);
                                                },

                                                onPanUpdate: (details) {
                                                  controller.movePlayer(
                                                    i,
                                                    details.delta.dx,
                                                    details.delta.dy,
                                                    larguraDisponivel,
                                                    alturaDisponivel,
                                                  );
                                                },

                                                onPanEnd: (_) {
                                                  controller.stopDragging();
                                                },

                                                onPanCancel:
                                                    controller.stopDragging,

                                                child: MouseRegion(
                                                  cursor:
                                                      SystemMouseCursors.grab,
                                                  child: PlayerWidget(
                                                    playerPositions:
                                                        slot.positions,
                                                    playerName: slot.name,
                                                    playerNumber: slot.number,
                                                    positionedPlayer:
                                                        slot.positionedPlayer,
                                                    fiedWidth:
                                                        larguraDisponivel,
                                                    indicatorPositionedColor: slot
                                                        .indicatorPositionedColor,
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
            Positioned(
              left: 35,
              top: 120,
              child: Obx(() {
                return FormationAutomaticIdicator(
                  automaticFormation: controller.automaticFormation.value,
                );
              }),
            ),
            // HomeHeader(
            //   topName: 'Prancheta',
            //   playerName: 'User Name',
            //   level: 14,
            //   rating: 84,
            //   onProfileTap: () {
            //     // TODO: navegar para a página de perfil.
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}

class FormationSelector extends StatefulWidget {
  final ClipboardController controller;

  const FormationSelector({required this.controller, super.key});

  @override
  State<FormationSelector> createState() => _FormationSelectorState();
}

class _FormationSelectorState extends State<FormationSelector> {
  late String? _formationSelect;

  @override
  void initState() {
    super.initState();
    _formationSelect = '4-4-2';
  }

  @override
  Widget build(BuildContext context) {
    final List<String> opcoes = TacticalFormations.formations.keys.toList();
    return ContainerDefaut(
      child: Column(
        children: [
          // 3. O seletor em si
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Formação',
              border: OutlineInputBorder(),
            ),
            initialValue: _formationSelect,
            hint: const Text('Selecione uma opção'),
            // Transforma a lista de Strings em itens do menu
            items: opcoes.map((chave) {
              return DropdownMenuItem<String>(value: chave, child: Text(chave));
            }).toList(),
            // Atualiza a tela quando o usuário escolhe uma opção
            onChanged: (String? newFormation) {
              if (newFormation == null) return;
              setState(() {
                _formationSelect = newFormation;
              });
              widget.controller.loadFormation(newFormation);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class FormationAutomaticIdicator extends StatelessWidget {
  final String automaticFormation;
  const FormationAutomaticIdicator({
    super.key,
    required this.automaticFormation,
  });

  @override
  Widget build(BuildContext context) {
    return ContainerDefaut(child: Text(automaticFormation));
  }
}
