import 'dart:math';

import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import './models/clipboard_models.dart';


class ClipboardController extends GetxController {
  final RxList<ActivePlayerSlot> activeSlots = <ActivePlayerSlot>[].obs;
  final RxInt selectedPlayerIndex = (-1).obs;
  

  @override
  void onInit() {
    super.onInit();
    loadFormation('4-4-2');
  }

  void loadFormation(String formationKey) {
    final baseSlots = TacticalFormations.formations[formationKey] ?? [];
    const mockPlayers = [
      ('Marcos', 'GOL'),
      ('Thiago','ZAG'),
      ('Felipe', 'ZAG'),
      ('Rodrigo','LE'),
      ('Enzo','PD'),
      ('Lucas','SA'),
      ('Gabriel','MEI'),
      ('Pedro','CA'),
      ('Rafael','PE'),
      ('Bruno','VOL'),
      ('Caio','MC'),
    ];

    activeSlots.assignAll([
      for (int i = 0; i < baseSlots.length; i++)
        ActivePlayerSlot(
        indicatorPositionedColor: getColorPositionByCoordinates(getPositionByCoordinates(baseSlots[i].nx, baseSlots[i].ny)),
          positionedPlayer:getPositionByCoordinates(baseSlots[i].nx, baseSlots[i].ny),
          name: mockPlayers[i % mockPlayers.length].$1,
          number: (i + 1).toString(),
          nx: baseSlots[i].nx,
          ny: baseSlots[i].ny,
        ),
    ]);
  }

  void movePlayer(
  int index,
  double deltaX,
  double deltaY,
  double fieldWidth,
  double fieldHeight,
) {
  if (index < 0 || index >= activeSlots.length) return;
  if (fieldWidth <= 0 || fieldHeight <= 0) return;

  final current = activeSlots[index];
  final nextNx = (current.nx + (deltaX / fieldWidth)).clamp(0.03, 0.97).toDouble();
  // >>> AJUSTE AQUI: amplie o limite inferior (ex: 0.98) <<<
  final nextNy = (current.ny + (deltaY / fieldHeight)).clamp(0.03, 0.98).toDouble();




  final newPosition = getPositionByCoordinates(nextNx, nextNy);
  final newPositonColor = getColorPositionByCoordinates(newPosition);
  activeSlots[index] = current.copyWith(
    nx: nextNx,
    ny: nextNy,
    positionedPlayer: newPosition,
    indicatorPositionedColor: newPositonColor,
  
    );

}




String getPositionByCoordinates(double nx, double ny) {
  // Goleiro: região central próxima ao próprio gol.
  if (ny >= 0.88 && nx >= 0.35 && nx <= 0.65) {
    return 'GOL';
  }

  // Região defensiva.
  if (ny >= 0.67) {
    if (nx < 0.20) return 'LE';
    if (nx > 0.85) return 'LD';
    return 'ZAG';
  }

  // Região do meio-campo.
  if (ny >= 0.33) {
    if (nx < 0.20) return 'ME';
    if (nx > 0.85) return 'MD';

    return ny >= 0.50 ? 'VOL' : 'MC';
  }

  if (ny >= 0.25 && nx >= 0.20 && nx <= 0.85) {
    
    return 'MEI';
  }

  if (ny >= 0.20 && nx >= 0.20 && nx <= 0.85) {
    
    return 'SA';
  }

  // Região ofensiva.
  if (nx < 0.20) return 'PE';
  if (nx > 0.85) return 'PD';

  return 'CA';
}




void selectPlayer(int index) {
  selectedPlayerIndex.value = index;
}

void clearSelection() {
  selectedPlayerIndex.value = -1;
}

Color getColorPositionByCoordinates( String positionedPlayer){

if (positionedPlayer == "GOL") {
    return  Colors.yellow;
  }


   if (positionedPlayer == "ZAG") {
    return Colors.blue;
  }

  if (positionedPlayer == "LE" || positionedPlayer == "LD") {
    return Colors.lightBlueAccent;
  }


    if (positionedPlayer == "VOL" ) {
    return Colors.lightGreenAccent;
  }

  


  if ( positionedPlayer == "MC" || positionedPlayer == "MD" || positionedPlayer == "ME") {
    return Colors.green;
  }


    if ( positionedPlayer == "MEI") {
    return Colors.greenAccent;
  }

  

  


  if (positionedPlayer == "ATA" || positionedPlayer == "CA" || positionedPlayer == "SA" || positionedPlayer == "PD" || positionedPlayer == "PE") {
    return Colors.redAccent;
  }  


 return Colors.white;


}

}