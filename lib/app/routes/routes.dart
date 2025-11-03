import 'package:assets_management/app/bindings/home_binding.dart';
import 'package:assets_management/app/bindings/login_binding.dart';
import 'package:assets_management/app/modules/home/home_view.dart';
import 'package:assets_management/app/modules/landing/landing_view.dart';
import 'package:get/get.dart';

class Routes {
  static const home = '/home';
  static const login = '/login';
}

class AppPages {
  static const initialPage = Routes.home;
  static final route = [
    GetPage(name: Routes.home, page: () => HomeView(), binding: HomeBinding()),

    GetPage(name: Routes.login, page: () => LoginView(), binding: LoginBinding()),
  ];
}
