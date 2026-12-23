import 'dart:math';

import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import './models/clipboard_models.dart';


class ClipboardController extends GetxController {
  final RxList<ActivePlayerSlot> activeSlots = <ActivePlayerSlot>[].obs;
  final RxInt selectedPlayerIndex = (-1).obs;
  final RxString automaticFormation = ''.obs;
  final RxList<String> highlightedPositons = <String>[].obs;
  

  @override
  void onInit() {
    super.onInit();
    loadFormation('4-4-2');
    automaticFormation.value = getAutomaticPosition(activeSlots);
  }

  void loadFormation(String formationKey) {
    final baseSlots = TacticalFormations.formations[formationKey] ?? [];
  final mockPlayers = [
  TeamPlayer(
    userId: '1',
    name: 'Marcos',
    number: '1',
    positions: ['GOL'],
  ),
  TeamPlayer(
    userId: '2',
    name: 'Robert',
    number: '2',
    positions: ['LD'],
  ),
  TeamPlayer(
    userId: '3',
    name: 'Felipe',
    number: '3',
    positions: ['ZAG'],
  ),
  TeamPlayer(
    userId: '4',
    name: 'Rodrigo',
    number: '4',
    positions: ['ZAG'],
  ),
  TeamPlayer(
    userId: '5',
    name: 'Gabriel',
    number: '5',
    positions: ['VOL', 'MEI', 'SA','MC'],
  ),
  TeamPlayer(
    userId: '6',
    name: 'Yuri',
    number: '6',
    positions: ['LE'],
  ),
  TeamPlayer(
    userId: '7',
    name: 'Antônio',
    number: '7',
    positions: ['PD', 'CA', 'SA'],
  ),
  TeamPlayer(
    userId: '8',
    name: 'Thiago',
    number: '8',
    positions: ['VOL', 'ME', 'MC', 'MD'],
  ),
  TeamPlayer(
    userId: '9',
    name: 'Medina',
    number: '9',
    positions: ['CA', 'SA'],
  ),
  TeamPlayer(
    userId: '10',
    name: 'Enzo',
    number: '10',
    positions: ['VOL', 'MC'],
  ),
  TeamPlayer(
    userId: '11',
    name: 'thaun',
    number: '11',
    positions: ['PE'],
  ),
];

    activeSlots.assignAll([
      for (int i = 0; i < baseSlots.length; i++)
        ActivePlayerSlot(
          positions: mockPlayers[i % mockPlayers.length].positions,
        indicatorPositionedColor: getColorPositionByCoordinates(getPositionByCoordinates(baseSlots[i].nx, baseSlots[i].ny)),
          positionedPlayer:getPositionByCoordinates(baseSlots[i].nx, baseSlots[i].ny),
          name: mockPlayers[i % mockPlayers.length].name,
          number: (i + 1).toString(),
          userId: mockPlayers[i % mockPlayers.length].userId,
          nx: baseSlots[i].nx,
          ny: baseSlots[i].ny,
        ),
    ]);

    automaticFormation.value = getAutomaticPosition(activeSlots);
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
   automaticFormation.value = getAutomaticPosition(activeSlots);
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
    if (nx < 0.18) return 'ME';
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

String getAutomaticPosition (RxList<ActivePlayerSlot> activeSlots){
  int lineDefense = 0;
  int lineEntryDefenseMiddle = 0;
  int lineMiddle = 0;
  int lineEntryMiddleAtack = 0;
  int lineAtack = 0;
 for ( var player  in  activeSlots ) {
  
 if(player.positionedPlayer == 'ZAG'|| player.positionedPlayer == 'LE' ||  player.positionedPlayer == 'LD')
  {
     lineDefense++;
  }

  if(player.positionedPlayer == 'MC'|| player.positionedPlayer == 'MD'|| player.positionedPlayer == 'ME')
  {
     lineMiddle++;
  }

   if(player.positionedPlayer == 'PE'|| player.positionedPlayer == 'PD'|| player.positionedPlayer == 'SA' || player.positionedPlayer == 'CA')
  {
     lineAtack++;
  }

    if( player.positionedPlayer == 'VOL' ){
    
       lineEntryDefenseMiddle++;

    }

    if( player.positionedPlayer == 'MEI' ){
       lineEntryMiddleAtack++;

    }

  }

  if( lineMiddle == 2 || (lineMiddle == 2 && lineEntryMiddleAtack == 0) || lineEntryDefenseMiddle == 0 || lineMiddle == 0 || (lineEntryDefenseMiddle == 1 && lineMiddle == 3)  || (lineMiddle == 1 && (lineEntryMiddleAtack == 1 ||  lineEntryMiddleAtack == 0 )) ){
    
     return '$lineDefense - ${lineMiddle + lineEntryDefenseMiddle + lineEntryMiddleAtack } - $lineAtack';
   } 
   
   else if( lineEntryMiddleAtack == 0 && lineAtack == 0){
    return '$lineDefense - ${lineMiddle + lineEntryDefenseMiddle}';
   }

    else if(lineAtack == 0 && lineEntryMiddleAtack > 0){
    return '$lineDefense - ${lineMiddle + lineEntryDefenseMiddle} - $lineEntryMiddleAtack';
   }

   else{
    return '$lineDefense - $lineEntryDefenseMiddle - ${lineMiddle + lineEntryMiddleAtack} - $lineAtack';
   }

   
  
}

void startDragging(int index){
  if(index < 0 || index >= activeSlots.length ) return;

  selectedPlayerIndex.value = index;


  highlightedPositons.assignAll(
    activeSlots[index].positions,
  );
}


void stopDragging(){

  selectedPlayerIndex.value = -1;
  highlightedPositons.clear();
}


}

