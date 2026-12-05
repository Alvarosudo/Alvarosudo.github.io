import 'dart:async';
import 'package:flutter/material.dart';
import 'config/theme.dart';
import 'config/constants.dart';
import 'sections/nav_bar.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/projects_section.dart';
import 'sections/skills_section.dart';
import 'sections/contact_section.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Álvaro Antonio Quiles Ruiz — Robotics Engineer',
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScroll()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('> initializing', style: AppTheme.sectionComment),
            const SizedBox(height: 20),
            SizedBox(
              width: 200,
              child: TweenAnimationBuilder(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(seconds: 2),
                builder: (_, v, __) => ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: v,
                    backgroundColor: surfaceColor,
                    color: accentColor,
                    minHeight: 3,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainScroll extends StatefulWidget {
  const MainScroll({super.key});

  @override
  State<MainScroll> createState() => _MainScrollState();
}

class _MainScrollState extends State<MainScroll> {
  final _projectsKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _showSection(GlobalKey key) {
    final section = key.currentContext;
    if (section != null) {
      Scrollable.ensureVisible(
        section,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 64),
                HeroSection(
                  onTapProjects: () => _showSection(_projectsKey),
                  onTapContact: () => _showSection(_contactKey),
                ),
                ProjectsSection(key: _projectsKey),
                AboutSection(key: _aboutKey),
                SkillsSection(key: _skillsKey),
                ContactSection(key: _contactKey),
                const FooterSection(),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(
              onTapProjects: () => _showSection(_projectsKey),
              onTapAbout: () => _showSection(_aboutKey),
              onTapSkills: () => _showSection(_skillsKey),
              onTapContact: () => _showSection(_contactKey),
            ),
          ),
        ],
      ),
    );
  }
}
