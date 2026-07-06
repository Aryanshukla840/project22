import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class IconActionButton extends StatefulWidget {
  const IconActionButton({
    required this.icon,
    required this.tooltip,
    this.badgeCount = 0,
    this.onPressed,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final int badgeCount;
  final VoidCallback? onPressed;

  @override
  State<IconActionButton> createState() => _IconActionButtonState();
}

class _IconActionButtonState extends State<IconActionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.primary.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              tooltip: widget.tooltip,
              onPressed: widget.onPressed,
              icon: Icon(widget.icon, size: 27),
            ),
          ),
          if (widget.badgeCount > 0)
            Positioned(
              right: 8,
              top: 7,
              child: Container(
                width: 9,
                height: 9,
                decoration: const BoxDecoration(
                  color: AppColors.warning,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
