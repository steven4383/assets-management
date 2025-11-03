import 'package:assets_management/app/models/assets_list_model.dart';
import 'package:assets_management/app/modules/home/home_controller.dart';
import 'package:assets_management/app/utils/constant.dart';
import 'package:assets_management/app/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAssetForm extends StatefulWidget {
  final HotelAsset? existingAsset;
  final bool isEdit;

  const AddAssetForm({super.key, this.existingAsset, this.isEdit = false});

  @override
  State<AddAssetForm> createState() => _AddAssetFormState();
}

class _AddAssetFormState extends State<AddAssetForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _assetNumber = TextEditingController();
  final TextEditingController _assetCategory = TextEditingController();
  final TextEditingController _assetName = TextEditingController();
  final TextEditingController _quantity = TextEditingController();
  final TextEditingController _unit = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _status = TextEditingController();
  final TextEditingController _purchaseDate = TextEditingController();
  final TextEditingController _maintenanceDay = TextEditingController();
  final TextEditingController _lastMaintenanceDate = TextEditingController();

  String? selectedStatus;
  String? selectedCategory;
  String? selectedAssetName;

  final List<String> statusList = ["Working", "Under Maintenance", "Good", "Not Working", "In Use"];

  @override
  void initState() {
    super.initState();

    if (widget.isEdit && widget.existingAsset != null) {
      final a = widget.existingAsset!;
      _assetNumber.text = a.assetNumber;
      _assetCategory.text = a.assetCategory;
      _assetName.text = a.assetName;
      _quantity.text = a.quantity.toString();
      _unit.text = a.unit;
      _location.text = a.location;
      _status.text = a.status;
      _purchaseDate.text = a.purchaseDate;
      _maintenanceDay.text = a.maintenanceDay.toString();
      _lastMaintenanceDate.text = a.lastMaintenanceDate;

      selectedCategory = a.assetCategory;

      // ✅ validate if the assetName exists in that category
      final categoryAssets = hotelFoodAssets.firstWhere(
        (e) => e["category"] == a.assetCategory,
        orElse: () => {"assets": []},
      )["assets"];

      if (categoryAssets != null && (categoryAssets as List).contains(a.assetName)) {
        selectedAssetName = a.assetName;
      } else {
        selectedAssetName = null; // avoid invalid value
      }

      selectedStatus = a.status;
    }
  }

  List<String> get assetNames {
    if (selectedCategory == null) return [];
    final categoryMap = hotelFoodAssets.firstWhere(
      (e) => e["category"] == selectedCategory,
      orElse: () => {"assets": []},
    );
    return List<String>.from(categoryMap["assets"] ?? []);
  }

  Future<void> _pickDate(TextEditingController controller) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (pickedDate != null) {
      controller.text = pickedDate.toString().split(' ')[0];
    }
  }

  void _saveAsset() {
    if (!_formKey.currentState!.validate()) return;

    final asset = HotelAsset(
      assetNumber: _assetNumber.text,
      assetCategory: _assetCategory.text,
      assetName: _assetName.text,
      quantity: int.tryParse(_quantity.text) ?? 0,
      unit: _unit.text,
      location: _location.text,
      status: _status.text,
      purchaseDate: _purchaseDate.text,
      maintenanceDay: int.tryParse(_maintenanceDay.text) ?? 0,
      lastMaintenanceDate: _lastMaintenanceDate.text,
    );

    final controller = Get.find<HomeController>();

    if (widget.isEdit && widget.existingAsset != null) {
      final index = controller.listAssets.indexWhere((e) => e.assetNumber == widget.existingAsset!.assetNumber);
      if (index != -1) {
        controller.listAssets[index] = asset;
        Get.snackbar("Updated", "✅ Asset updated successfully!");
      }
    } else {
      controller.listAssets.add(asset);
      clearController();
      Get.snackbar("Added", "✅ Asset added successfully!");
    }
  }

  void clearController() {
    _assetNumber.clear();
    _assetCategory.clear();
    _assetName.clear();
    _quantity.clear();
    _unit.clear();
    _location.clear();
    _status.clear();
    _purchaseDate.clear();
    _maintenanceDay.clear();
    _lastMaintenanceDate.clear();

    setState(() {
      selectedCategory = null;
      selectedAssetName = null;
      selectedStatus = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.isEdit ? "Edit Asset" : "Add New Asset"),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(_assetNumber, "Asset Number", "e.g. A011"),
              _buildCategoryDropdown(),
              _buildAssetDropdown(),
              _buildTextField(_quantity, "Quantity", "e.g. 2", keyboardType: TextInputType.number),
              _buildTextField(_unit, "Unit", "e.g. pcs"),
              _buildTextField(_location, "Location", "e.g. Main Kitchen"),
              _buildStatusDropdown(),
              _buildDatePicker(_purchaseDate, "Purchase Date *"),
              _buildTextField(
                _maintenanceDay,
                "Maintenance Days (optional)",
                "e.g. 30",
                keyboardType: TextInputType.number,
                requiredField: false,
              ),
              _buildDatePicker(_lastMaintenanceDate, "Last Maintenance Date (optional)", requiredField: false),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                child: ElevatedButton.icon(
                  icon: Icon(widget.isEdit ? Icons.save_as : Icons.add),
                  label: Text(widget.isEdit ? "Update Asset" : "Add Asset"),
                  onPressed: _saveAsset,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------------- UI Helpers -------------------------

  Widget _buildCategoryDropdown() => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: "Select Category *",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
      ),
      value: selectedCategory,
      validator: (value) => value == null ? 'Please select a category' : null,
      items: hotelFoodAssets
          .map((e) => DropdownMenuItem<String>(value: e["category"], child: Text(e["category"])))
          .toList(),
      onChanged: (value) {
        setState(() {
          selectedCategory = value;
          selectedAssetName = null;
          _assetCategory.text = value ?? '';
        });
      },
    ),
  );

  Widget _buildAssetDropdown() => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: "Select Asset Name *",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
      ),
      value: selectedAssetName,
      validator: (value) => value == null ? 'Please select an asset name' : null,
      items: assetNames.map((name) => DropdownMenuItem<String>(value: name, child: Text(name))).toList(),
      onChanged: (value) {
        setState(() {
          selectedAssetName = value;
          _assetName.text = value ?? '';
        });
      },
    ),
  );

  Widget _buildStatusDropdown() => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: "Status",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
      ),
      value: selectedStatus,
      items: statusList.map((status) => DropdownMenuItem<String>(value: status, child: Text(status))).toList(),
      onChanged: (value) {
        setState(() {
          selectedStatus = value;
          _status.text = value ?? '';
        });
      },
      validator: (value) => value == null ? 'Please select a status' : null,
    ),
  );

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    String hint, {
    TextInputType keyboardType = TextInputType.text,
    bool requiredField = true,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
        ),
        validator: (value) {
          if (requiredField && (value == null || value.isEmpty)) {
            return 'Enter $label';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDatePicker(TextEditingController controller, String label, {bool requiredField = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        onTap: () => _pickDate(controller),
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        validator: (value) {
          if (requiredField && (value == null || value.isEmpty)) {
            return 'Select $label';
          }
          return null;
        },
      ),
    );
  }
}
