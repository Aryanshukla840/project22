import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/birthday_model.dart';
import 'custom_button.dart';
import 'network_avatar.dart';

class BirthdayCard extends StatelessWidget {
  const BirthdayCard({
    required this.title,
    required this.actionLabel,
    required this.people,
    super.key,
  });

  final String title;
  final String actionLabel;
  final List<BirthdayModel> people;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF47394D),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('✨', style: TextStyle(fontSize: 24)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Text('✨', style: TextStyle(fontSize: 24)),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 58,
            child: Stack(
              children: [
                for (var index = 0; index < people.length; index++)
                  Positioned(
                    left: index * 44,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        NetworkAvatar(
                          imageUrl: people[index].avatarUrl,
                          radius: 29,
                          borderColor: AppColors.primary.withValues(
                            alpha: 0.35,
                          ),
                        ),
                        const Positioned(
                          right: -2,
                          top: -8,
                          child: Text('🎂', style: TextStyle(fontSize: 16)),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Text(
                'Total',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.45),
                ),
              ),
              const Spacer(),
              Container(width: 2, height: 34, color: Colors.white24),
              const SizedBox(width: 18),
              Text(
                '${people.length}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 18),
              Container(width: 2, height: 34, color: Colors.white24),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              label: actionLabel,
              icon: Icons.send_outlined,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
