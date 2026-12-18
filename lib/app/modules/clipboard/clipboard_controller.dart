import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import './models/clipboard_models.dart';


class ClipboardController extends GetxController {
  final RxList<ActivePlayerSlot> activeSlots = <ActivePlayerSlot>[].obs;
  final RxInt selectedPlayerIndex = (-1).obs;

  @override
  void onInit() {
    super.onInit();
    loadFormation('4-3-3');
  }

  void loadFormation(String formationKey) {
    final baseSlots = TacticalFormations.formations[formationKey] ?? [];
    const mockPlayers = [
      ('Marcos', '1'),
      ('Thiago', '2'),
      ('Felipe', '3'),
      ('Rodrigo', '4'),
      ('Enzo', '6'),
      ('Lucas', '5'),
      ('Gabriel', '8'),
      ('Pedro', '11'),
      ('Rafael', '7'),
      ('Bruno', '10'),
      ('Caio', '9'),
    ];

    activeSlots.assignAll([
      for (int i = 0; i < baseSlots.length; i++)
        ActivePlayerSlot(
          indicatorPositionedColor: baseSlots[i].color,
          positionedPlayer: baseSlots[i].role,
          name: mockPlayers[i % mockPlayers.length].$1,
          number: mockPlayers[i % mockPlayers.length].$2,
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
    if (nx < 0.33) return 'LE';
    if (nx > 0.67) return 'LD';
    return 'ZAG';
  }

  // Região do meio-campo.
  if (ny >= 0.33) {
    if (nx < 0.33) return 'ME';
    if (nx > 0.67) return 'MD';

    return ny >= 0.50 ? 'VOL' : 'MEI';
  }

  // Região ofensiva.
  if (nx < 0.33) return 'PE';
  if (nx > 0.67) return 'PD';

  return 'ATA';
}




void selectPlayer(int index) {
  selectedPlayerIndex.value = index;
}

void clearSelection() {
  selectedPlayerIndex.value = -1;
}

Color getColorPositionByCoordinates( String positionedPlayer){

if (positionedPlayer == "GOL") {
    return Colors.cyanAccent;
  }


   if (positionedPlayer == "ZAG") {
    return Colors.deepOrangeAccent;
  }

  if (positionedPlayer == "LE" || positionedPlayer == "LD") {
    return Colors.amber;
  }


  if (positionedPlayer == "VOL" || positionedPlayer == "MEI") {
    return Colors.limeAccent;
  }


  if (positionedPlayer == "PD" || positionedPlayer == "PE") {
    return Colors.cyan;
  }


  if (positionedPlayer == "MD" || positionedPlayer == "ME" ) {
    return Colors.yellowAccent;
  }


  if (positionedPlayer == "ATA" || positionedPlayer == "CA" || positionedPlayer == "SA") {
    return Colors.red;
  }  


 return Colors.cyanAccent;


}

}