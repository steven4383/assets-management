import 'package:assets_management/app/controller/app_binding.dart';
import 'package:assets_management/app/modules/landing/landing_view.dart';
import 'package:assets_management/app/routes/routes.dart';
import 'package:assets_management/app/theme/text_theme.dart';
import 'package:assets_management/app/theme/theme.dart';
import 'package:assets_management/app/widgets/bottom_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final storage = GetStorage();
  final isLoggedIn = storage.read('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;
    TextTheme textTheme = createTextTheme(context, "Roboto", "Roboto");
    MaterialTheme theme = MaterialTheme(textTheme);
    return GetMaterialApp(
      title: 'Assets Management',
      home: isLoggedIn ? const BottomTabBar() : const LoginView(),
      // initialRoute: Routes.home,
      debugShowCheckedModeBanner: false,
      theme: theme.light(),
      initialBinding: AppBinding(),
    );
  }
}
