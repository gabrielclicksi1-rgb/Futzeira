import 'package:futzera_app/app/core/utils/id_generator.dart';
import 'package:futzera_app/domain/enums/dominant_foot.dart';

class PlayerProfile {
  final String id;
  final String userId;
  final List<String> positions;
  final DominantFoot dominantFoot;
  

   PlayerProfile({
    String? id,
    required this.userId,
    required this.positions,
    required this.dominantFoot,
  }) : id = id ?? IdGenerator.generate();
}


