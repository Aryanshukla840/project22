import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/project_model.dart';
import 'hover_scale.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({required this.project, super.key});

  final ProjectModel project;

  @override
  Widget build(BuildContext context) {
    final featured = project.isFeatured;
    return HoverScale(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: featured
              ? const LinearGradient(
                  colors: [Color(0xFFFF286B), Color(0xFFE8205E)],
                )
              : null,
          color: featured ? null : Colors.white.withValues(alpha: 0.05),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: project.imageUrl,
                width: 54,
                height: 54,
                fit: BoxFit.cover,
                placeholder: (_, _) => Container(color: Colors.white12),
                errorWidget: (_, _, _) => const Icon(Icons.image_outlined),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    project.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.76),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Edit project',
              onPressed: () {},
              icon: const Icon(Icons.edit_rounded, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectsCard extends StatelessWidget {
  const ProjectsCard({required this.projects, super.key});

  final List<ProjectModel> projects;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.deeperNavy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'All Projects',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          if (projects.isEmpty)
            SizedBox(
              height: 210,
              child: Center(
                child: Text(
                  'No projects found',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.72)),
                ),
              ),
            )
          else
            SizedBox(
              height: 260,
              child: Scrollbar(
                thumbVisibility: true,
                child: ListView.separated(
                  primary: false,
                  padding: EdgeInsets.zero,
                  itemCount: projects.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) =>
                      ProjectCard(project: projects[index]),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
