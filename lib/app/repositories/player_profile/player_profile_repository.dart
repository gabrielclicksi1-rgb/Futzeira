import 'package:futzera_app/domain/entities/player_profile.dart';

abstract class PlayerProfileRepository {
  Future <PlayerProfile> create(PlayerProfile profile);

  Future <PlayerProfile?> findByUserId(String userId);
}