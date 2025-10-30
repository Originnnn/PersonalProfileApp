import 'package:flutter/material.dart';

import '../models/profile.dart';

class SkillSection extends StatelessWidget {
  const SkillSection({
    super.key,
    required this.skills,
  });

  final List<Skill> skills;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Kỹ năng',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const Divider(height: 1),
            ...skills.map(
              (skill) => ListTile(
                title: Text(skill.name),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: LinearProgressIndicator(
                    value: skill.proficiency,
                    minHeight: 6,
                  ),
                ),
                trailing: Text('${(skill.proficiency * 100).round()}%'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
