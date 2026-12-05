import 'package:flutter/material.dart';

import '../config/constants.dart';
import '../widgets/shared.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const _skills = [
    'ROS 2',
    'Nav2',
    'Gazebo',
    'Python',
    'C++',
    'YOLO11',
    'Open3D',
    'RobotStudio',
    'RAPID',
    'Inverse kinematics',
    'Embedded control',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: defaultPadding,
        vertical: sectionPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              const SectionHeader(
                comment: '// skills',
                title: 'Robotics Toolkit',
                subtitle: 'Tools and techniques used in the projects above.',
              ),
              const SizedBox(height: 28),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final skill in _skills) TechTag(label: skill),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
