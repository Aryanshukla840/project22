import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/project_controller.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProjectController>();
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 430, minHeight: 52),
      child: TextField(
        onChanged: controller.updateSearch,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.72)),
          suffixIcon: const Icon(Icons.search_rounded, color: Colors.white70),
          filled: true,
          fillColor: const Color(0xFF2A2444),
          contentPadding: const EdgeInsets.symmetric(horizontal: 26),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.secondary,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
