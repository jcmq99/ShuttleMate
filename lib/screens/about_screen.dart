import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),

          // App logo and information
          Center(
            child: Column(
              children: [
                Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Icon(
                    Icons.directions_bus,
                    size: 48,
                    color: colors.onSecondaryContainer,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  'ShuttleMate',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'Version 1.0.0',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Your campus journey made easier.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // About the application
          _buildSection(
            context: context,
            title: 'About the App',
            icon: Icons.info_outline,
            child: Text(
              'ShuttleMate is a campus shuttle timetable '
              'application designed to help students conveniently '
              'check shuttle routes, departure times and boarding '
              'stops.',
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: colors.onSurface,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Development team
          _buildSection(
            context: context,
            title: 'Development Team',
            icon: Icons.groups_outlined,
            child: const Column(
              children: [
                _TeamMemberTile(
                  name: 'Tengku Athirah Husna binti Tengku Amirnudin',
                ),

                Divider(),

                _TeamMemberTile(name: 'Nur Lisa Ashiqeen binti Mohd Fadzullah'),

                Divider(),

                _TeamMemberTile(name: 'Nur Ainn Alyaa binti Aris'),

                Divider(),

                _TeamMemberTile(
                  name: 'Syarifah Noraqielah binti Syed Nor Azli',
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Course and university information
          Column(
            children: [
              Text(
                'CSCI 4311 – Mobile Application Development',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'International Islamic University Malaysia',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                '© 2026 ShuttleMate',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  // Reusable section card
  Widget _buildSection({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: colors.onSurfaceVariant, size: 23),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            child,
          ],
        ),
      ),
    );
  }
}

// Reusable team member widget
class _TeamMemberTile extends StatelessWidget {
  final String name;

  const _TeamMemberTile({required this.name});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,

      leading: CircleAvatar(
        backgroundColor: colors.secondaryContainer,
        child: Icon(Icons.person_outline, color: colors.onSecondaryContainer),
      ),

      title: Text(
        name,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}
