import 'package:flutter/material.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<HelpItem> helpItems = [
      HelpItem(
        icon: Icons.camera_alt,
        title: 'How to use the Camera Solver',
        description:
            'Point your camera at a clearly written math problem. Ensure good lighting and that the problem is fully visible in the frame.',
      ),
      HelpItem(
        icon: Icons.upload_file,
        title: 'Uploading Files',
        description:
            'You can upload images (JPG, PNG) or PDF files containing math problems. Make sure the text is legible.',
      ),
      HelpItem(
        icon: Icons.school,
        title: 'Education Levels',
        description:
            'Select your education level to get explanations tailored to your knowledge. You can change this anytime in settings.',
      ),
      HelpItem(
        icon: Icons.psychology,
        title: 'Understanding AI Explanations',
        description:
            'The AI provides step-by-step solutions. Key concepts are highlighted. Tap on any step to see more detailed explanations.',
      ),
      HelpItem(
        icon: Icons.book,
        title: 'Learning Categories',
        description:
            'Browse categories from basic algebra to advanced mathematics. Each category contains structured topics with practice problems.',
      ),
      HelpItem(
        icon: Icons.dark_mode,
        title: 'Dark Mode',
        description:
            'The app automatically follows your system theme. You can manually toggle this in Settings > Appearance.',
      ),
      HelpItem(
        icon: Icons.contact_support,
        title: 'Contact Support',
        description:
            'Need more help? Email us at support@aimathtutor.com or visit our website for tutorials.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Help Center')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: helpItems.length,
        itemBuilder: (context, index) {
          final item = helpItems[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.colorScheme.outline.withOpacity(0.1),
              ),
            ),
            child: ExpansionTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  item.icon,
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
              ),
              title: Text(
                item.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(
                    item.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class HelpItem {
  final IconData icon;
  final String title;
  final String description;

  HelpItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}
