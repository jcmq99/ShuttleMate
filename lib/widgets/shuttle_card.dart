
import 'package:flutter/material.dart';
import '../models/shuttle.dart';

// Reusable Shuttle Card
class ShuttleCard extends StatelessWidget {
  final Shuttle shuttle;
  final VoidCallback? onTap;
  final bool isNext;

  const ShuttleCard({
    super.key,
    required this.shuttle,
    this.onTap,
    this.isNext = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: isNext ? colors.primaryContainer : null,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.secondaryContainer,
          child: Icon(
            Icons.directions_bus,
            color: colors.onSecondaryContainer,
          ),
        ),

        title: Text(
          shuttle.route,
          style: theme.textTheme.titleSmall,
        ),

        subtitle: Text(
          '${shuttle.time} - ${shuttle.day}\n${shuttle.stop}',
          style: theme.textTheme.bodySmall,
        ),

        trailing: isNext
            ? const Text('Next bus')
            : (onTap == null
                ? null
                : const Icon(Icons.chevron_right)),

        isThreeLine: true,
        onTap: onTap,
      ),
    );
  }
}

// Reusable Shuttle Information Card
class ShuttleInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ShuttleInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          icon,
          color: colors.primary,
        ),

        title: Text(
          title,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),

        subtitle: Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: colors.onSurface,
          ),
        ),
      ),
    );
  }
}

// Statistics Card (E3)
class ShuttleStatsCard extends StatelessWidget {
  final int totalDepartures;
  final int totalRoutes;

  const ShuttleStatsCard({
    super.key,
    required this.totalDepartures,
    required this.totalRoutes,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Icon(
                    Icons.directions_bus,
                    color: colors.primary,
                    size: 26,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '$totalDepartures',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    'Total Schedules',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              height: 65,
              width: 1,
              color: colors.outlineVariant,
            ),

            Expanded(
              child: Column(
                children: [
                  Icon(
                    Icons.alt_route,
                    color: colors.primary,
                    size: 26,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '$totalRoutes',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    'Total Routes',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable Departure Schedule Card
class ShuttleScheduleCard extends StatelessWidget {
  final Shuttle shuttle;

  const ShuttleScheduleCard({
    super.key,
    required this.shuttle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.secondaryContainer,
          child: Icon(
            Icons.access_time,
            color: colors.onSecondaryContainer,
          ),
        ),

        title: Text(
          shuttle.time,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(shuttle.day),

        trailing: Icon(
          Icons.check_circle,
          color: colors.primary,
        ),
      ),
    );
  }
}
