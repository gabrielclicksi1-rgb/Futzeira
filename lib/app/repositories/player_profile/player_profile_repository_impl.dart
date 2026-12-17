// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:developer';
import 'package:futzera_app/app/core/rest_client/rest_client.dart';
import 'package:futzera_app/app/models/player_profile_model.dart';
import 'package:futzera_app/app/repositories/player_profile/player_profile_repository.dart';
import 'package:futzera_app/domain/entities/player_profile.dart';

class PlayerProfileRepositoryImpl implements PlayerProfileRepository {
  
  final RestClient _restClient;


  PlayerProfileRepositoryImpl({
    required RestClient restClient,
  }) : _restClient = restClient;

  @override
  Future<PlayerProfile> create(PlayerProfile profile) async{
     final profileModel = PlayerProfileModel(
      id: profile.id,
      userId: profile.userId,
      positions: profile.positions,
      dominantFoot: profile.dominantFoot,
    );

    final result = await _restClient.post('/playerProfiles', profileModel.toMap());

    if(result.hasError){
      const message = 'Erro ao cadastrar perfil do jogador';

      log(message,
          error: result.statusText,
          stackTrace: StackTrace.current,
      );

      throw RestClientException(message);
    }

    return PlayerProfileModel.fromMap(result.body);
  }

  @override
    Future<PlayerProfile?> findByUserId(String userId) async{
      final result = await _restClient.get(
        '/playerProfiles?userId=$userId',
      );

      if (result.hasError){
        throw RestClientException('Erro ao consultar perfil do jogador');
      }

       final profiles = result.body as List;

       if(profiles.isEmpty) {
        return null;
       }

       return PlayerProfileModel.fromMap(profiles.first);
    }

}
