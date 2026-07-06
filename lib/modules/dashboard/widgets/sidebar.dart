import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../controllers/profile_controller.dart';
import '../controllers/sidebar_controller.dart';
import 'network_avatar.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({this.forceExpanded = false, super.key});

  final bool forceExpanded;

  @override
  Widget build(BuildContext context) {
    final sidebar = Get.find<SidebarController>();
    final profile = Get.find<ProfileController>();

    return Obx(() {
      final sidebarCollapsed = sidebar.isCollapsed.value;
      final collapsed = !forceExpanded && sidebarCollapsed;
      return AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        width: collapsed
            ? AppConstants.collapsedSidebarWidth
            : AppConstants.sidebarWidth,
        child: Material(
          color: Theme.of(context).colorScheme.surface,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 14),
                  child: Row(
                    mainAxisAlignment: collapsed
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(child: _Logo(collapsed: collapsed)),
                      if (!forceExpanded && !collapsed)
                        IconButton(
                          tooltip: 'Collapse',
                          onPressed: sidebar.toggleCollapsed,
                          icon: const Icon(Icons.keyboard_double_arrow_left),
                        ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Obx(() {
                  final employee = profile.employee.value;
                  if (employee == null) return const SizedBox(height: 190);
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: collapsed
                        ? Padding(
                            padding: const EdgeInsets.symmetric(vertical: 26),
                            child: NetworkAvatar(
                              imageUrl: employee.avatarUrl,
                              radius: 26,
                              borderColor: AppColors.warning,
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(vertical: 30),
                            child: Column(
                              children: [
                                NetworkAvatar(
                                  imageUrl: employee.avatarUrl,
                                  radius: 42,
                                  borderColor: AppColors.warning,
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  employee.name,
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  constraints: const BoxConstraints(
                                    minWidth: 96,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: AppColors.darkNavy.withValues(
                                        alpha: 0.2,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    employee.role,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ],
                            ),
                          ),
                  );
                }),
                const Divider(height: 1),
                Expanded(
                  child: ListView(
                    primary: false,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    children: [
                      for (
                        var index = 0;
                        index < sidebar.menuItems.length;
                        index++
                      )
                        Obx(
                          () => _SidebarItem(
                            title: sidebar.menuItems[index].title,
                            icon: sidebar.menuItems[index].icon,
                            selected: sidebar.selectedIndex.value == index,
                            collapsed: collapsed,
                            onTap: () => sidebar.select(index),
                          ),
                        ),
                      const SizedBox(height: 10),
                      _WorkspaceHeader(collapsed: collapsed),
                      _WorkspaceItem(title: 'Adstacks', collapsed: collapsed),
                      _WorkspaceItem(title: 'Finance', collapsed: collapsed),
                    ],
                  ),
                ),
                _SidebarItem(
                  title: 'Setting',
                  icon: Icons.settings_outlined,
                  selected: false,
                  collapsed: collapsed,
                  onTap: () {},
                ),
                _SidebarItem(
                  title: 'Logout',
                  icon: Icons.logout_rounded,
                  selected: false,
                  collapsed: collapsed,
                  onTap: () {},
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.collapsed});

  final bool collapsed;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      _logoSvg,
      width: collapsed ? 44 : 96,
      semanticsLabel: 'Adstacks',
    );
  }
}

class _SidebarItem extends StatefulWidget {
  const _SidebarItem({
    required this.title,
    required this.icon,
    required this.selected,
    required this.collapsed,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool selected;
  final bool collapsed;
  final VoidCallback onTap;

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 56,
            padding: EdgeInsets.symmetric(
              horizontal: widget.collapsed ? 0 : 20,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? AppColors.background
                  : _hovered
                  ? AppColors.primary.withValues(alpha: 0.08)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisAlignment: widget.collapsed
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 4,
                  height: selected ? 28 : 0,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                if (!widget.collapsed) const SizedBox(width: 16),
                Icon(
                  widget.icon,
                  color: selected ? Colors.black : AppColors.text,
                  size: 24,
                ),
                if (!widget.collapsed) ...[
                  const SizedBox(width: 18),
                  Expanded(
                    child: Text(
                      widget.title,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: selected
                            ? FontWeight.w800
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WorkspaceHeader extends StatelessWidget {
  const _WorkspaceHeader({required this.collapsed});

  final bool collapsed;

  @override
  Widget build(BuildContext context) {
    if (collapsed) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Icon(Icons.add_rounded),
      );
    }
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
      color: AppColors.primary.withValues(alpha: 0.12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'WORKSPACES',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          const Icon(Icons.add_rounded),
        ],
      ),
    );
  }
}

class _WorkspaceItem extends StatelessWidget {
  const _WorkspaceItem({required this.title, required this.collapsed});

  final String title;
  final bool collapsed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      title: collapsed ? null : Text(title),
      leading: collapsed ? const Icon(Icons.workspaces_outline) : null,
      trailing: collapsed
          ? null
          : const Icon(Icons.keyboard_arrow_down_rounded),
      contentPadding: EdgeInsets.symmetric(horizontal: collapsed ? 32 : 64),
      onTap: () {},
    );
  }
}

const _logoSvg = '''
<svg width="150" height="88" viewBox="0 0 150 88" fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M32 54L57 8L83 54H69L64 44H50L45 54H32Z" fill="#ffffff" stroke="#E83A7A" stroke-width="4"/>
<path d="M86 17C97 7 126 9 130 23C134 37 111 39 101 41C91 43 90 49 104 51C113 52 122 49 128 43L139 54C129 64 99 66 90 55C78 41 92 32 108 29C121 27 119 20 109 19C103 18 96 21 92 25L86 17Z" fill="#ffffff" stroke="#7449F5" stroke-width="4"/>
<text x="38" y="80" font-family="Arial" font-size="22" fill="#D73365">Adstacks</text>
</svg>
''';
