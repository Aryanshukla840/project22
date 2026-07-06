import 'package:flutter/material.dart';

class HoverScale extends StatefulWidget {
  const HoverScale({required this.child, this.scale = 1.02, super.key});

  final Widget child;
  final double scale;

  @override
  State<HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<HoverScale> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        scale: _hovered ? widget.scale : 1,
        child: widget.child,
      ),
    );
  }
}
