import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/profile.dart';

class SocialLinksSection extends StatelessWidget {
  const SocialLinksSection({
    super.key,
    required this.links,
  });

  final List<SocialLink> links;

  Future<void> _openLink(BuildContext context, Uri url) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      scaffoldMessenger.showSnackBar(
        const SnackBar(content: Text('Không thể mở liên kết.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Liên kết',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const Divider(height: 1),
          ...links.map(
            (link) => ListTile(
              leading: Icon(link.icon),
              title: Text(link.label),
              subtitle: Text(link.url.toString()),
              onTap: () => _openLink(context, link.url),
            ),
          ),
        ],
      ),
    );
  }
}
