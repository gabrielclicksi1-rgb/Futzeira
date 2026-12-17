import 'dart:developer';

import 'package:futzera_app/app/core/constants/constants.dart';
import 'package:futzera_app/app/core/mixins/loader_mixin.dart';
import 'package:futzera_app/app/core/mixins/messages_mixin.dart';
import 'package:futzera_app/app/core/rest_client/rest_client.dart';
import 'package:futzera_app/app/repositories/auth/auth_repository.dart';
import 'package:futzera_app/app/repositories/player_profile/player_profile_repository.dart';
import 'package:futzera_app/domain/entities/player_profile.dart';
import 'package:futzera_app/domain/enums/dominant_foot.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class RegisterController extends GetxController
    with LoaderMixin, MessagesMixin {
  final AuthRepository _authRepository;
  final PlayerProfileRepository _playerProfileRepository;

  final RxList<String> selectedPositions = <String>[].obs;
  final dominantFoot = 'Destro'.obs;

  final _loading = false.obs;
  final _message = Rxn<MessageModel>();

  RegisterController({
    required AuthRepository authRepository,
    required PlayerProfileRepository playerProfileRepository,
  }) : _authRepository = authRepository,
       _playerProfileRepository = playerProfileRepository;

  void togglePosition(String position) {
    if (selectedPositions.contains(position)) {
      selectedPositions.remove(position);
    } else {
      selectedPositions.add(position);
    }
  }

  void selectDominantFoot(String foot) {
    dominantFoot.value = foot;
  }

  DominantFoot _convertDominantFoot(String foot) {
    switch (foot.toLowerCase()) {
      case 'destro':
      case 'right':
        return DominantFoot.right;

      case 'canhoto':
      case 'left':
        return DominantFoot.left;

      case 'ambidestro':
      case 'both':
        return DominantFoot.both;

      default:
        throw ArgumentError('Pé dominante inválido: $foot');
    }
  }

  Future<void> register({
    required String name,
    required String userName,
    required String email,
    required String password,
  }) async {
    _loading.value = true;

    try {
      // 1. Cria a conta do usuário.
      final userLogged = await _authRepository.register(
        name,
        userName,
        email,
        password,
      );

      // 2. Cria a entidade do perfil esportivo.
      final playerProfile = PlayerProfile(
        userId: userLogged.id.toString(),
        positions: selectedPositions.toList(),
        dominantFoot: _convertDominantFoot(dominantFoot.value),
      );

      // 3. Persiste o perfil esportivo.
      await _playerProfileRepository.create(playerProfile);

      // 4. Armazena o ID após concluir as duas operações.
      await GetStorage().write(
        Constants.USER_KEY,
        userLogged.id,
      );
    } on RestClientException catch (e, s) {
      log(
        'Erro ao registrar usuário ou perfil',
        error: e,
        stackTrace: s,
      );

      _message(
        MessageModel(
          title: 'Erro',
          message: e.message,
          type: MessageType.error,
        ),
      );
    } catch (e, s) {
      log(
        'Erro ao realizar cadastro',
        error: e,
        stackTrace: s,
      );

      _message(
        MessageModel(
          title: 'Erro',
          message: 'Não foi possível concluir o cadastro.',
          type: MessageType.error,
        ),
      );
    } finally {
      _loading.value = false;
    }
  }

  @override
  void onInit() {
    messageListener(_message);
    loaderListener(_loading);
    super.onInit();
  }
}