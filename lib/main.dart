import 'package:flutter/material.dart';

import 'data/profile_data.dart';
import 'models/profile.dart';
import 'theme/app_theme.dart';
import 'widgets/profile_header.dart';
import 'widgets/skill_section.dart';
import 'widgets/social_links_section.dart';

void main() {
  runApp(const PersonalProfileApp());
}

class PersonalProfileApp extends StatefulWidget {
  const PersonalProfileApp({super.key});

  @override
  State<PersonalProfileApp> createState() => _PersonalProfileAppState();
}

class _PersonalProfileAppState extends State<PersonalProfileApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(
      () => _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Profile',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: ProfileScreen(
        profile: demoProfile,
        onToggleTheme: _toggleTheme,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.profile,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  final UserProfile profile;
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= 900;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Hồ sơ cá nhân'),
            actions: [
              IconButton(
                tooltip: isDarkMode ? 'Chuyển sang Light Mode' : 'Chuyển sang Dark Mode',
                onPressed: onToggleTheme,
                icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              ),
            ],
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: _ProfileColumn(profile: profile),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SkillSection(skills: profile.skills),
                                  const SizedBox(height: 16),
                                  SocialLinksSection(links: profile.socialLinks),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _ProfileColumn(profile: profile),
                            const SizedBox(height: 16),
                            SkillSection(skills: profile.skills),
                            const SizedBox(height: 16),
                            SocialLinksSection(links: profile.socialLinks),
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProfileColumn extends StatelessWidget {
  const _ProfileColumn({
    required this.profile,
  });

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileHeader(profile: profile),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Giới thiệu',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Đây là ví dụ về ứng dụng Flutter đơn giản để trình bày hồ sơ cá nhân.'
                  ' Ứng dụng minh họa cách xây dựng giao diện responsive với Material Design.',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
