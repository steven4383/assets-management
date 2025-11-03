import 'package:assets_management/app/modules/home/create_assets.dart';
import 'package:assets_management/app/modules/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HotelAssetListView extends GetView<HomeController> {
  const HotelAssetListView({super.key});

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'working':
        return Colors.green;
      case 'good':
        return Colors.blue;
      case 'in use':
        return Colors.teal;
      case 'under maintenance':
        return Colors.orange;
      case 'in stock':
        return Colors.purple;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: controller.listAssets.length,
        itemBuilder: (context, index) {
          final asset = controller.listAssets[index];
          final nextDate = asset.nextMaintenanceDate;

          return GestureDetector(
            onTap: () {
              Get.to(() => AddAssetForm(isEdit: true, existingAsset: asset));
            },
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.all(5),
                  title: Text(asset.assetName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        asset.assetCategory,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 2),
                      // Text("Location: ${asset.location}"),
                      if (nextDate != null)
                        Text(
                          "Next Maintenance: ${nextDate.toLocal().toString().split(' ')[0]}",
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                    ],
                  ),
                  trailing: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: _getStatusColor(asset.status),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(asset.status, style: TextStyle(fontSize: 12, color: Colors.white)),
                    ),
                  ),
                ),

                Divider(height: 0.2),
              ],
            ),
          );
        },
      ),
    );
  }
}
