import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/creator_model.dart';
import 'network_avatar.dart';

class CreatorTile extends StatelessWidget {
  const CreatorTile({required this.creator, super.key});

  final CreatorModel creator;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          NetworkAvatar(imageUrl: creator.avatarUrl, radius: 18),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: Text(
              creator.username,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              '${creator.artworks}',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.82)),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                minHeight: 8,
                value: creator.rating,
                backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.secondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopCreatorsCard extends StatelessWidget {
  const TopCreatorsCard({required this.creators, super.key});

  final List<CreatorModel> creators;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.deeperNavy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Creators',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Text('Name', style: _headerStyle(context)),
              ),
              Expanded(child: Text('Artworks', style: _headerStyle(context))),
              Expanded(child: Text('Rating', style: _headerStyle(context))),
            ],
          ),
          const Divider(color: Colors.white12, height: 22),
          Expanded(
            child: ListView.builder(
              primary: false,
              padding: EdgeInsets.zero,
              itemCount: creators.length,
              itemBuilder: (context, index) =>
                  CreatorTile(creator: creators[index]),
            ),
          ),
        ],
      ),
    );
  }

  TextStyle? _headerStyle(BuildContext context) =>
      Theme.of(context).textTheme.titleSmall?.copyWith(
        color: Colors.white.withValues(alpha: 0.62),
        fontWeight: FontWeight.w700,
      );
}
