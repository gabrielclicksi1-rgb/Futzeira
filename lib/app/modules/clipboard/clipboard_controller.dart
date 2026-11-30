import 'package:futzera_app/app/modules/clipboard/clipboard_page.dart';
import 'package:get/get.dart';

class ActivePlayerSlot {
  final String role;
  final String name;
  final String number;
  final double nx;
  final double ny;

  const ActivePlayerSlot({
    required this.role,
    required this.name,
    required this.number,
    required this.nx,
    required this.ny,
  });

  ActivePlayerSlot copyWith({double? nx, double? ny}) {
    return ActivePlayerSlot(
      role: role,
      name: name,
      number: number,
      nx: nx ?? this.nx,
      ny: ny ?? this.ny,
    );
  }
}

class ClipboardController extends GetxController {
  final RxList<ActivePlayerSlot> activeSlots = <ActivePlayerSlot>[].obs;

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
      ('Gabriel', '10'),
      ('Pedro', '8'),
      ('Rafael', '11'),
      ('Bruno', '9'),
      ('Caio', '7'),
    ];

    activeSlots.assignAll([
      for (int i = 0; i < baseSlots.length; i++)
        ActivePlayerSlot(
          role: baseSlots[i].role,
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
  final nextNx = (current.nx + (deltaX / fieldWidth)).clamp(0.03, 0.97);
  // >>> AJUSTE AQUI: amplie o limite inferior (ex: 0.98) <<<
  final nextNy = (current.ny + (deltaY / fieldHeight)).clamp(0.03, 0.98);

  activeSlots[index] = current.copyWith(nx: nextNx, ny: nextNy);
}
}