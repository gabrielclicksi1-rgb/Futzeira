import 'package:futzera_app/app/modules/auth/register/register_controller.dart';
import 'package:futzera_app/app/repositories/auth/auth_repository.dart';
import 'package:futzera_app/app/repositories/auth/auth_repository_impl.dart';
import 'package:futzera_app/app/repositories/player_profile/player_profile_repository.dart';
import 'package:futzera_app/app/repositories/player_profile/player_profile_repository_impl.dart';
import 'package:get/get.dart';

class RegisterBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(restClient: Get.find()),
    );



    Get.lazyPut<PlayerProfileRepository>(() => PlayerProfileRepositoryImpl(restClient:  Get.find()));

    Get.lazyPut(
      () => RegisterController(authRepository: Get.find(), playerProfileRepository: Get.find(),)
    );
  }
}
