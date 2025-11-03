import 'package:assets_management/app/modules/landing/login_controller.dart';
import 'package:assets_management/app/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBar extends GetView<LoginController> implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final Widget? leading;
  final Color? backgroundColor;
  const CustomAppBar({super.key, this.title, this.actions, this.leading, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title ?? ""),
      actions: actions,
      leading: leading,
      backgroundColor: backgroundColor ?? Colors.white,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
