import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import 'custom_button.dart';

class DashboardBanner extends StatelessWidget {
  const DashboardBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 620;
        return Container(
          constraints: const BoxConstraints(minHeight: 210),
          padding: EdgeInsets.all(compact ? 24 : 34),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [Color(0xFF5A2EEB), Color(0xFFFF86A9)],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.22),
                blurRadius: 34,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: _ShapesPainter())),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: compact ? constraints.maxWidth : 420,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'ETHEREUM 2.0',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Colors.white.withValues(alpha: 0.82),
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Top Rating\nProject',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Trending project and high rating Project Created by team.',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.86),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 28),
                    CustomButton(
                      label: 'Learn More.',
                      isDark: true,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ShapesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    paint.color = const Color(0xFF111827).withValues(alpha: 0.9);
    canvas.save();
    canvas.translate(size.width * 0.68, size.height * 0.06);
    canvas.rotate(-0.4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width * 0.18, size.height * 0.24),
        const Radius.circular(42),
      ),
      paint,
    );
    paint.color = const Color(0xFFB32DCE);
    final path = Path()
      ..moveTo(size.width * 0.74, size.height * 0.33)
      ..lineTo(size.width * 0.9, size.height * 0.48)
      ..lineTo(size.width * 0.8, size.height * 0.82)
      ..lineTo(size.width * 0.66, size.height * 0.52)
      ..close();
    canvas.drawPath(path, paint);
    paint.color = const Color(0xFF30C6F4);
    canvas.save();
    canvas.translate(size.width * 0.52, size.height * 0.48);
    canvas.rotate(-math.pi / 5);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width * 0.16, size.height * 0.18),
        const Radius.circular(18),
      ),
      paint,
    );
    canvas.restore();
    paint.color = const Color(0xFF13D9B0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.62, size.height * 0.87, 170, 60),
        const Radius.circular(24),
      ),
      paint,
    );
    paint.color = Colors.white.withValues(alpha: 0.8);
    canvas.drawCircle(Offset(size.width * 0.94, size.height * 0.72), 54, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
