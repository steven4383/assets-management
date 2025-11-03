import 'package:assets_management/app/modules/home/home_controller.dart';
import 'package:assets_management/app/modules/landing/login_controller.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
