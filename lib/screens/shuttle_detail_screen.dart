import 'package:flutter/material.dart';

import '../models/shuttle.dart';
import '../widgets/shuttle_card.dart';
import 'add_edit_shuttle_screen.dart';

class ShuttleDetailScreen extends StatelessWidget {
  final Shuttle shuttle;
  final List<Shuttle> allShuttles;

  const ShuttleDetailScreen({
    super.key,
    required this.shuttle,
    this.allShuttles = const [],
  });

  // Edit shuttle schedule
  Future<void> _editShuttle(BuildContext context) async {
    final updatedShuttle = await Navigator.push<Shuttle>(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditShuttleScreen(shuttle: shuttle),
      ),
    );

    if (updatedShuttle != null && context.mounted) {
      Navigator.pop(context, updatedShuttle);
    }
  }

  // Delete shuttle schedule
  Future<void> _deleteShuttle(BuildContext context) async {
    final confirmDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Shuttle?'),

        content: const Text(
          'Are you sure you want to delete this shuttle schedule?',
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text('Cancel'),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmDelete == true && context.mounted) {
      Navigator.pop(context, 'deleted');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    // Get departures belonging to the selected route
    final routeSchedules =
        (allShuttles.isEmpty
              ? <Shuttle>[shuttle]
              : allShuttles
                    .where((item) => item.route == shuttle.route)
                    .toList())
          ..sort((a, b) => a.time.compareTo(b.time));

    // Count total schedules
    final totalSchedules = allShuttles.isEmpty ? 1 : allShuttles.length;

    // Count unique routes
    final routeNames = <String>{};

    for (final item in allShuttles) {
      routeNames.add(item.route);
    }

    routeNames.add(shuttle.route);

    final totalRoutes = routeNames.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Shuttle Details')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Available Shuttle
            Text(
              'Available Shuttle',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ShuttleCard(shuttle: shuttle),

            const SizedBox(height: 20),

            // Route Information
            Text(
              'Route Information',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ShuttleInfoCard(
              icon: Icons.location_on_outlined,
              title: 'Boarding Stop',
              value: shuttle.stop,
            ),

            ShuttleInfoCard(
              icon: Icons.calendar_month_outlined,
              title: 'Operating Days',
              value: shuttle.day,
            ),

            ShuttleInfoCard(
              icon: Icons.directions_bus_outlined,
              title: 'Vehicle Type',
              value: shuttle.busType,
            ),

            const SizedBox(height: 12),

            // Statistics Card (E3)
            ShuttleStatsCard(
              totalDepartures: totalSchedules,
              totalRoutes: totalRoutes,
            ),

            const SizedBox(height: 12),

            // Edit and Delete Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                TextButton.icon(
                  onPressed: () => _editShuttle(context),
                  icon: const Icon(Icons.edit, size: 17),
                  label: const Text('Edit'),
                ),

                const SizedBox(width: 8),

                TextButton.icon(
                  onPressed: () => _deleteShuttle(context),
                  icon: const Icon(Icons.delete_outline, size: 17),
                  label: const Text('Delete'),
                  style: TextButton.styleFrom(foregroundColor: colors.error),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Departure Schedule
            Text(
              'Departure Schedule',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              'Available departure times for this route',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 12),

            for (final item in routeSchedules)
              ShuttleScheduleCard(shuttle: item),

            const SizedBox(height: 8),

            // Information Note
            Card(
              child: ListTile(
                leading: Icon(Icons.info_outline, color: colors.primary),

                title: const Text('Shuttle Information'),

                subtitle: const Text(
                  'Please arrive at the boarding stop '
                  'a few minutes before the scheduled departure.',
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
