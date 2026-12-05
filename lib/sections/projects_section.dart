import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/constants.dart';
import '../config/theme.dart';
import '../data/featured_projects.dart';
import '../data/projects.dart' show ProjectData;
import '../widgets/shared.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: defaultPadding,
        vertical: sectionPadding,
      ),
      child: Column(
        children: [
          const SectionHeader(
            comment: '// projects',
            title: 'Robotics Projects',
            subtitle: 'Autonomous navigation, robot control and perception.',
          ),
          const SizedBox(height: 40),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const gap = 16.0;
                  final columns = constraints.maxWidth >= 940
                      ? 3
                      : constraints.maxWidth >= 610
                          ? 2
                          : 1;
                  final cardWidth =
                      (constraints.maxWidth - gap * (columns - 1)) / columns;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final project in featuredProjects)
                        SizedBox(
                          width: cardWidth,
                          child: _ProjectCard(project: project),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final ProjectData project;

  const _ProjectCard({required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  project.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (project.image.isNotEmpty) ...[
                const SizedBox(width: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.asset(
                    project.image,
                    width: 82,
                    height: 62,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Text(
            project.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final tag in project.tags) TechTag(label: tag),
            ],
          ),
          if (project.url.isNotEmpty) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => launchUrl(Uri.parse(project.url)),
              style: TextButton.styleFrom(foregroundColor: accentColor),
              child: const Text('View on GitHub ↗'),
            ),
          ],
        ],
      ),
    );
  }
}
