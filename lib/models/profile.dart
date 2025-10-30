import 'package:flutter/material.dart';

/// Model representing a single social media/action link.
class SocialLink {
  const SocialLink({
    required this.label,
    required this.icon,
    required this.url,
  });

  final String label;
  final IconData icon;
  final Uri url;
}

/// Model representing a single skill with a relative proficiency score.
class Skill {
  const Skill({
    required this.name,
    required this.proficiency,
  }) : assert(proficiency >= 0 && proficiency <= 1);

  final String name;
  final double proficiency;
}

/// Aggregate profile model consumed by the UI.
class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.role,
    required this.bio,
    required this.avatarUrl,
    required this.location,
    required this.email,
    required this.skills,
    required this.socialLinks,
  });

  final String fullName;
  final String role;
  final String bio;
  final String avatarUrl;
  final String location;
  final String email;
  final List<Skill> skills;
  final List<SocialLink> socialLinks;
}
