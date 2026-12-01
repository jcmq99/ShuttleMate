
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const Color primaryColor = Color(0xFF2563EB);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          // App logo and information
          Center(
            child: Column(
              children: [
                Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.directions_bus_rounded,
                    size: 48,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 14),

                const Text(
                  'ShuttleMate',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Your campus journey made easier.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // About the application
          _buildSection(
            title: 'About the App',
            icon: Icons.info_outline,
            child: const Text(
              'ShuttleMate is a campus shuttle timetable '
              'application designed to help students conveniently '
              'check shuttle routes, departure times and boarding '
              'stops.',
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Development team
          _buildSection(
            title: 'Development Team',
            icon: Icons.groups_outlined,
            child: const Column(
              children: [
                _TeamMemberTile(
                  name: 'Tengku Athirah Husna binti Tengku Amirnudin',
                ),

                Divider(),

                _TeamMemberTile(
                  name: 'Nur Lisa Ashiqeen binti Mohd Fadzullah',
                ),

                Divider(),

                _TeamMemberTile(
                  name: 'Nur Ainn Alyaa binti Aris',
                ),

                Divider(),

                _TeamMemberTile(
                  name: 'Syarifah Noraqielah binti Syed Nor Azli',
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Course and university information
          const Column(
            children: [
              Text(
                'CSCI 4311 – Mobile Application Development',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 6),

              Text(
                'International Islamic University Malaysia',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

              SizedBox(height: 16),

              Text(
                '© 2026 ShuttleMate',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // Reusable section container
  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: primaryColor,
                size: 23,
              ),

              const SizedBox(width: 10),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          child,
        ],
      ),
    );
  }
}

// Reusable team member widget
class _TeamMemberTile extends StatelessWidget {
  final String name;

  const _TeamMemberTile({
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,

      leading: const CircleAvatar(
        backgroundColor: Color(0xFFE8EFFF),
        child: Icon(
          Icons.person_outline,
          color: AboutScreen.primaryColor,
        ),
      ),

      title: Text(
        name,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}
