import 'package:futzera_app/domain/entities/player_profile.dart';
import 'package:futzera_app/domain/enums/dominant_foot.dart';

class PlayerProfileModel extends PlayerProfile{
   PlayerProfileModel({
    super.id,
    required super.userId,
    required super.positions,
    required super.dominantFoot,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'positions': positions,
      'dominantFoot': dominantFoot.name,
    };
  }

  factory PlayerProfileModel.fromMap(Map<String, dynamic> map) {
    return PlayerProfileModel(
      id: map['id'].toString(),
      userId: map['userId'].toString(),
      positions: List<String>.from(map['positions'] ?? []),
      dominantFoot: DominantFoot.values.firstWhere((foot) => foot.name == map['dominantFoot'],),
    );
  }
}