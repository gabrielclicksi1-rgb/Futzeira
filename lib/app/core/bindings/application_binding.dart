
import 'package:futzera_app/app/core/rest_client/rest_client.dart';
import 'package:futzera_app/app/core/services/auth_services.dart';
import 'package:get/get.dart';

class ApplicationBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<AuthServices>(
      AuthServices(),
      permanent: true,
    );

    Get.find<AuthServices>().init();

    Get.lazyPut<RestClient>(
      () => RestClient(),
      fenix: true,
    );
  }
}