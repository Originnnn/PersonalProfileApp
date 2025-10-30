import 'package:flutter/material.dart';

import '../models/profile.dart';

/// Static data used by the demo application.
final UserProfile demoProfile = UserProfile(
  fullName: 'Võ Văn Hưng',
  role: 'Senior Flutter Developer',
  bio:
      'Flutter enthusiast with a passion for building delightful, accessible mobile experiences.'
      ' Loves mentoring teams and crafting clean architectures.',
  avatarUrl:
      'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=400&q=80',
  location: 'Đà Nẵng, Việt Nam',
  email: 'hungvv.22it@vku.udn.vn',
  skills: const [
    Skill(name: 'Flutter', proficiency: 0.95),
    Skill(name: 'Dart', proficiency: 0.9),
    Skill(name: 'Firebase', proficiency: 0.75),
    Skill(name: 'UI/UX', proficiency: 0.7),
  ],
  socialLinks: [
    SocialLink(
      label: 'GitHub',
      icon: Icons.code,
      url: Uri.https('github.com', '/Originnnn'),
    ),
    SocialLink(
      label: 'LinkedIn',
      icon: Icons.business_center,
      url: Uri.https('www.linkedin.com', '/in/hungvovan'),
    ),
    SocialLink(
      label: 'Website',
      icon: Icons.public,
      url: Uri.https('hungvo.dev', ''),
    ),
  ],
);
