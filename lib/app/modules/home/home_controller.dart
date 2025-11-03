import 'package:assets_management/app/models/assets_list_model.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  Rx<int> count = 0.obs;

  var listAssets = <HotelAsset>[
    HotelAsset(
      assetNumber: "A001",
      assetCategory: "Main Kitchen Equipment",
      assetName: "Combi Oven (Steam + Convection)",
      quantity: 2,
      unit: "pcs",
      location: "Main Kitchen",
      status: "Working",
      purchaseDate: "2023-01-12",
      maintenanceDay: 45,
      lastMaintenanceDate: "2025-09-20",
    ),
    HotelAsset(
      assetNumber: "A002",
      assetCategory: "Main Kitchen Equipment",
      assetName: "Blast Chiller",
      quantity: 1,
      unit: "pcs",
      location: "Main Kitchen",
      status: "Working",
      purchaseDate: "2022-11-05",
      maintenanceDay: 60,
      lastMaintenanceDate: "2025-09-15",
    ),
  ].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  void addCount() {
    count.value = count.value + 1;
  }
}
