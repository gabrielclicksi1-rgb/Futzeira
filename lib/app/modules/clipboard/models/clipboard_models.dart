import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class TeamPlayer {
  final String userId;
  final String name;
  final String number;
  final String? photoUrl;
  final List<String> positions;

  const TeamPlayer({
    required this.userId,
    required this.name,
    required this.number,
    this.photoUrl,
    required this.positions,
  });
}

// Representa somente uma posição no campo.
class FormationSlot {
  final Color? color;
  // final String role;
  final double nx;
  final double ny;

  const FormationSlot({
    this.color,
    //required this.role,
    required this.nx,
    required this.ny,
  });
}

// Representa um jogador ocupando uma posição.
class ActivePlayerSlot {
  final List<String> positions;
  final Color? indicatorPositionedColor;
  final String positionedPlayer;
  final String name;
  final String number;
  final String? userId;
  final double nx;
  final double ny;

  const ActivePlayerSlot({
    required this.positions,
    this.indicatorPositionedColor,
    required this.positionedPlayer,
    required this.name,
    required this.number,
    this.userId,
    required this.nx,
    required this.ny,
  });

  ActivePlayerSlot copyWith({
    double? nx,
    double? ny,
    String? name,
    String? number,
    String? positionedPlayer,
    Color? indicatorPositionedColor,
     List<String>? positions,
     String? userId,
  }) {
    return ActivePlayerSlot(
       positions: positions ?? this.positions,
      indicatorPositionedColor:
      indicatorPositionedColor ?? this.indicatorPositionedColor,
      positionedPlayer: positionedPlayer ?? this.positionedPlayer,
      name: name ?? this.name,
      number: number ?? this.number,
      userId: userId ?? this.userId,
      nx: nx ?? this.nx,
      ny: ny ?? this.ny,
    );
  }
}

// Guarda as formações táticas disponíveis.
class TacticalFormations {
  static Map<String, List<FormationSlot>> formations = {
    '4-3-3': [
      FormationSlot(nx: 0.50, ny: 0.89),// GOL 1
      FormationSlot(nx: 0.86, ny: 0.70),// LD 2
      FormationSlot(nx: 0.63, ny: 0.74),// ZAD 3
      FormationSlot(nx: 0.38, ny: 0.74),// ZAE 4
      FormationSlot(nx: 0.50, ny: 0.58),// VOL 5
      FormationSlot(nx: 0.14, ny: 0.70),// LE 6
      FormationSlot(nx: 0.12, ny: 0.22), // MD/PD 7
      FormationSlot(nx: 0.70, ny: 0.40), // VOL/MC 8
      FormationSlot(nx: 0.50, ny: 0.19), // CA 9
      FormationSlot(nx: 0.30, ny: 0.40), // MEI/MD/MC 10
      FormationSlot(nx: 0.88, ny: 0.22), // PE/ME 11
   
    ],
    '4-4-2': [
      FormationSlot(nx: 0.50, ny: 0.89),// GOL 1
      FormationSlot(nx: 0.86, ny: 0.70),// LD 2
      FormationSlot(nx: 0.63, ny: 0.74),// ZAD 3
      FormationSlot(nx: 0.38, ny: 0.74),// ZAE 4
      FormationSlot(nx: 0.38, ny: 0.50), // VOL 5
      FormationSlot(nx: 0.14, ny: 0.70),// LE 6
      FormationSlot(nx: 0.14, ny: 0.43), // MD/PD 7
      FormationSlot(nx: 0.62, ny: 0.50),  // VOL/MC 8
      FormationSlot(nx: 0.62, ny: 0.19), // CA 9
      FormationSlot(nx: 0.86, ny: 0.43), // MEI/MD/MC 10
      FormationSlot(nx: 0.38, ny: 0.20), // SA/PE/ME 11

      
    ],

    '4-2-3-1': [
      FormationSlot(nx: 0.50, ny: 0.89),// GOL 1
      FormationSlot(nx: 0.86, ny: 0.70),// LD 2
      FormationSlot(nx: 0.63, ny: 0.74),// ZAD 3
      FormationSlot(nx: 0.38, ny: 0.74),// ZAE 4
      FormationSlot(nx: 0.38, ny: 0.55), // VOL 5
      FormationSlot(nx: 0.14, ny: 0.70),// LE 6
      FormationSlot(nx: 0.14, ny: 0.43), // MD/PD 7
      FormationSlot(nx: 0.62, ny: 0.55),  // VOL/MC 8
      FormationSlot(nx: 0.50, ny: 0.17), // CA 9
      FormationSlot(nx: 0.50, ny: 0.32), // MEI/MD/MC 10
       FormationSlot(nx: 0.86, ny: 0.43),// PE/ME 11

    ],

    '4-1-4-1': [
      FormationSlot(nx: 0.50, ny: 0.89),// GOL 1
      FormationSlot(nx: 0.86, ny: 0.70),// LD 2
      FormationSlot(nx: 0.63, ny: 0.74),// ZAD 3
      FormationSlot(nx: 0.38, ny: 0.74),// ZAE 4
      FormationSlot(nx: 0.50, ny: 0.60), // VOL 5
      FormationSlot(nx: 0.14, ny: 0.70),// LE 6
      FormationSlot(nx: 0.14, ny: 0.43), // MD/PD 7
      FormationSlot(nx: 0.38, ny: 0.45),  // VOL/MC 8
      FormationSlot(nx: 0.50, ny: 0.19), // CA 9
      FormationSlot(nx: 0.62, ny: 0.45), // MEI/MD/MC 10
      FormationSlot(nx: 0.86, ny: 0.43), // PE/ME 11
    ],
  };
}
