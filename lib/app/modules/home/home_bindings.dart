import 'package:futzera_app/app/modules/clipboard/clipboard_controller.dart';
import 'package:get/get.dart';
import './home_controller.dart';

class HomeBindings implements Bindings {
    @override
    void dependencies() {
        Get.put(HomeController());

         Get.lazyPut<ClipboardController>(
      () => ClipboardController(),
      fenix: true,
    );
    }
}