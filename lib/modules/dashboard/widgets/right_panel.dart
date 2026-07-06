import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/profile_controller.dart';
import 'birthday_card.dart';
import 'calendar_card.dart';

class RightPanel extends StatelessWidget {
  const RightPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = Get.find<ProfileController>();
    return Container(
      color: AppColors.deeperNavy,
      padding: const EdgeInsets.fromLTRB(28, 34, 28, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const CalendarCard(),
          const SizedBox(height: 28),
          Obx(
            () => BirthdayCard(
              title: 'Today Birthday',
              actionLabel: 'Birthday Wishing',
              people: profile.birthdays.toList(growable: false),
            ),
          ),
          const SizedBox(height: 24),
          Obx(
            () => BirthdayCard(
              title: 'Anniversary',
              actionLabel: 'Anniversary Wishing',
              people: profile.anniversaries.toList(growable: false),
            ),
          ),
        ],
      ),
    );
  }
}
