import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SidebarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final RxBool isCollapsed = false.obs;

  final menuItems = const [
    SidebarMenuItem('Home', Icons.home_rounded),
    SidebarMenuItem('Employees', Icons.groups_2_outlined),
    SidebarMenuItem('Attendance', Icons.fact_check_outlined),
    SidebarMenuItem('Summary', Icons.calendar_month_outlined),
    SidebarMenuItem('Information', Icons.info_outline_rounded),
  ];

  void select(int index) => selectedIndex.value = index;
  void toggleCollapsed() => isCollapsed.toggle();
}

class SidebarMenuItem {
  const SidebarMenuItem(this.title, this.icon);

  final String title;
  final IconData icon;
}
