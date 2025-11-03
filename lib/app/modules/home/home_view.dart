import 'package:assets_management/app/modules/home/home_controller.dart';
import 'package:assets_management/app/modules/home/list.dart';
import 'package:assets_management/app/widgets/app_bar.dart';
import 'package:assets_management/app/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../landing/landing_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  void _showLogoutDialog(BuildContext context) {
    final storage = GetStorage();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                storage.erase();
                Navigator.of(context).pop();
                Get.offAll(() => const LoginView());
              },
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () => _showLogoutDialog(context), icon: Icon(Icons.account_circle_sharp)),
        ],
      ),
      drawer: AppDrawer(),
      // bottomNavigationBar: BottomTabBar(),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text("Overview", style: TextTheme.of(context).headlineMedium!.copyWith(fontWeight: FontWeight.w600)),
              Divider(color: Color(0xff4c662b)),

              Obx(() {
                final total = controller.listAssets.length;
                final working = controller.listAssets.where((a) => a.status == "Working").length;
                final good = controller.listAssets.where((a) => a.status == "Good").length;
                final underMaintenance = controller.listAssets.where((a) => a.status == "Under Maintenance").length;
                final notWorking = controller.listAssets.where((a) => a.status == "Not Working").length;

                return SizedBox(
                  height: 200,
                  child: Column(
                    children: [
                      _buildAssetSummaryRow("Total Assets", total),
                      _buildAssetSummaryRow("Working Assets", working),
                      _buildAssetSummaryRow("Good Assets", good),
                      _buildAssetSummaryRow("Under Maintenance Assets", underMaintenance),
                      _buildAssetSummaryRow("Not Working Assets", notWorking),
                    ],
                  ),
                );
              }),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Assets", style: TextTheme.of(context).headlineMedium!.copyWith(fontWeight: FontWeight.w600)),
                  TextButton(onPressed: () {}, child: Text("See all")),
                ],
              ),
              Divider(color: Color(0xff4c662b)),

              Expanded(child: HotelAssetListView()),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildAssetSummaryRow(String title, int value) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(value.toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    ),
  );
}
