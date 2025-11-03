class HotelAsset {
  final String assetNumber;
  final String assetCategory;
  final String assetName;
  final int quantity;
  final String unit;
  final String location;
  final String status;
  final String purchaseDate;
  final int maintenanceDay;
  final String lastMaintenanceDate;

  HotelAsset({
    required this.assetNumber,
    required this.assetCategory,
    required this.assetName,
    required this.quantity,
    required this.unit,
    required this.location,
    required this.status,
    required this.purchaseDate,
    required this.maintenanceDay,
    required this.lastMaintenanceDate,
  });

  // ✅ Convert from Map (for JSON parsing or static data)
  factory HotelAsset.fromMap(Map<String, dynamic> map) {
    return HotelAsset(
      assetNumber: map['assetNumber'] ?? '',
      assetCategory: map['assetCategory'] ?? '',
      assetName: map['assetName'] ?? '',
      quantity: map['quantity'] ?? 0,
      unit: map['unit'] ?? '',
      location: map['location'] ?? '',
      status: map['status'] ?? '',
      purchaseDate: map['purchaseDate'] ?? '',
      maintenanceDay: map['maintenanceDay'] ?? 0,
      lastMaintenanceDate: map['lastMaintenanceDate'] ?? '',
    );
  }

  // ✅ Convert to Map (useful for storage or JSON export)
  Map<String, dynamic> toMap() {
    return {
      'assetNumber': assetNumber,
      'assetCategory': assetCategory,
      'assetName': assetName,
      'quantity': quantity,
      'unit': unit,
      'location': location,
      'status': status,
      'purchaseDate': purchaseDate,
      'maintenanceDay': maintenanceDay,
      'lastMaintenanceDate': lastMaintenanceDate,
    };
  }

  DateTime? get nextMaintenanceDate {
    if (lastMaintenanceDate.isEmpty || maintenanceDay == 0) return null;
    final lastDate = DateTime.parse(lastMaintenanceDate);
    return lastDate.add(Duration(days: maintenanceDay));
  }
}
