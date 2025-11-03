import 'package:assets_management/app/modules/home/create_assets.dart';
import 'package:assets_management/app/modules/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/routes.dart';

class AppDrawer extends GetView<HomeController> {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              curve: Curves.bounceInOut,
              child: Text('Asstes Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                title: ElevatedButton(
                  onPressed: () {
                    Get.to(() => const AddAssetForm());
                  },
                  child: Text('Add Assets'),
                ),
                onTap: () {},
              ),
            ),
            // ListTile(
            //   title: const Text('Item 2'),
            //   onTap: () {
            //     // Update the state of the app.
            //     // ...
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}
