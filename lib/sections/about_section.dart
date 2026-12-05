import 'package:flutter/material.dart';

import '../config/constants.dart';
import '../widgets/shared.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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
                comment: '// about',
                title: 'About Me',
                subtitle: 'Robotics engineering, from software to hardware.',
              ),
              const SizedBox(height: 28),
              Text(
                "I'm Álvaro Antonio Quiles Ruiz. My projects include a ROS 2 "
                'inventory patrol with TurtleBot, a three-axis arm with a '
                'microcontroller and a Python control interface, and a '
                '3D object recognition pipeline built with Open3D.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
