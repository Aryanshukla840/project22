import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/responsive/responsive_layout.dart';
import '../controllers/notification_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/sidebar_controller.dart';
import '../controllers/theme_controller.dart';
import 'icon_action_button.dart';
import 'network_avatar.dart';
import 'search_field.dart';

class TopBar extends StatelessWidget {
  const TopBar({required this.onMenuPressed, super.key});

  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    final notifications = Get.find<NotificationController>();
    final profile = Get.find<ProfileController>();
    final themeController = Get.find<ThemeController>();
    final sidebar = Get.find<SidebarController>();
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (!isDesktop)
              IconButton(
                tooltip: 'Menu',
                onPressed: onMenuPressed,
                icon: const Icon(Icons.menu_rounded),
              )
            else
              Obx(
                () => IconButton(
                  tooltip: 'Toggle sidebar',
                  onPressed: sidebar.toggleCollapsed,
                  icon: Icon(
                    sidebar.isCollapsed.value
                        ? Icons.keyboard_double_arrow_right
                        : Icons.keyboard_double_arrow_left,
                  ),
                ),
              ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Home',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
            if (!isMobile) const Expanded(flex: 2, child: SearchField()),
            const SizedBox(width: 18),
            Obx(
              () => IconActionButton(
                icon: Icons.inventory_2_outlined,
                tooltip: 'Tasks',
                badgeCount: notifications.unreadCount,
              ),
            ),
            Obx(
              () => IconActionButton(
                icon: Icons.notifications_none_rounded,
                tooltip: 'Notifications',
                badgeCount: notifications.unreadCount,
              ),
            ),
            IconActionButton(
              icon: Icons.power_settings_new_rounded,
              tooltip: 'Toggle dark mode',
              onPressed: themeController.toggleTheme,
            ),
            const SizedBox(width: 12),
            Obx(() {
              final employee = profile.employee.value;
              return NetworkAvatar(
                imageUrl: employee?.avatarUrl ?? '',
                radius: 22,
              );
            }),
          ],
        ),
        if (isMobile) ...[const SizedBox(height: 16), const SearchField()],
      ],
    );
  }
}
