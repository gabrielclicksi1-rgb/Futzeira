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
  final Color color;
  final String role;
  final double nx;
  final double ny;

  const FormationSlot({
    required this.color,
    required this.role,
    required this.nx,
    required this.ny,
  });
}

// Representa um jogador ocupando uma posição.
class ActivePlayerSlot {
  final Color indicatorPositionedColor;
  final String positionedPlayer;
  final String name;
  final String number;
  final String? userId;
  final double nx;
  final double ny;

  const ActivePlayerSlot({
    required  this.indicatorPositionedColor,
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
    

  }) {
    return ActivePlayerSlot(
     indicatorPositionedColor:  indicatorPositionedColor ?? this.indicatorPositionedColor,
     positionedPlayer: positionedPlayer ?? this.positionedPlayer ,
      name: name ?? this.name,
      number: number ?? this.number,
      //userId: userId ?? this.userId,
      nx: nx ?? this.nx,
      ny: ny ?? this.ny,
    );
  }
}

// Guarda as formações táticas disponíveis.
class TacticalFormations {
  static const Map<String, List<FormationSlot>> formations = {
    '4-3-3': [
      FormationSlot(role: 'GOL', nx: 0.50, ny: 0.89, color: Colors.deepOrangeAccent),
      FormationSlot(role: 'LAT', nx: 0.16, ny: 0.74, color: Colors.deepOrangeAccent),
      FormationSlot(role: 'ZAG', nx: 0.38, ny: 0.77, color: Colors.deepOrangeAccent),
      FormationSlot(role: 'ZAG', nx: 0.62, ny: 0.77, color: Colors.deepOrangeAccent),
      FormationSlot(role: 'LAT', nx: 0.84, ny: 0.74, color: Colors.deepOrangeAccent),
      FormationSlot(role: 'VOL', nx: 0.50, ny: 0.58, color: Colors.deepOrangeAccent),
      FormationSlot(role: 'MEI', nx: 0.30, ny: 0.44, color: Colors.deepOrangeAccent),
      FormationSlot(role: 'MEI', nx: 0.70, ny: 0.44, color: Colors.deepOrangeAccent),
      FormationSlot(role: 'PE', nx: 0.20, ny: 0.22,  color: Colors.deepOrangeAccent),
      FormationSlot(role: 'ATA', nx: 0.50, ny: 0.15,  color: Colors.deepOrangeAccent),
      FormationSlot(role: 'PD', nx: 0.80, ny: 0.22,  color: Colors.deepOrangeAccent),
    ],
    // '4-4-2': [
    //   FormationSlot(role: 'GOL', nx: 0.50, ny: 0.89),
    //   FormationSlot(role: 'LAT', nx: 0.16, ny: 0.74),
    //   FormationSlot(role: 'ZAG', nx: 0.38, ny: 0.77),
    //   FormationSlot(role: 'ZAG', nx: 0.62, ny: 0.77),
    //   FormationSlot(role: 'LAT', nx: 0.84, ny: 0.74),
    //   FormationSlot(role: 'ME', nx: 0.16, ny: 0.50),
    //   FormationSlot(role: 'VOL', nx: 0.38, ny: 0.54),
    //   FormationSlot(role: 'VOL', nx: 0.62, ny: 0.54),
    //   FormationSlot(role: 'MD', nx: 0.84, ny: 0.50),
    //   FormationSlot(role: 'SA', nx: 0.35, ny: 0.20),
    //   FormationSlot(role: 'ATA', nx: 0.65, ny: 0.20),
    // ],

    // '4-2-3-1': [
    //   FormationSlot(role: 'GOL', nx: 0.50, ny: 0.89),
    //   FormationSlot(role: 'LE', nx: 0.16, ny: 0.74),
    //   FormationSlot(role: 'ZAG', nx: 0.38, ny: 0.77),
    //   FormationSlot(role: 'ZAG', nx: 0.62, ny: 0.77),
    //   FormationSlot(role: 'LD', nx: 0.84, ny: 0.74),
    //   FormationSlot(role: 'VOL', nx: 0.38, ny: 0.60),
    //   FormationSlot(role: 'VOL', nx: 0.62, ny: 0.60),
    //   FormationSlot(role: 'ME', nx: 0.16, ny: 0.50),
    //   FormationSlot(role: 'MD', nx: 0.84, ny: 0.50),
    //   FormationSlot(role: 'MEI', nx: 0.50, ny: 0.45),
    //   FormationSlot(role: 'ATA', nx: 0.50, ny: 0.25),
    // ],
  };
}