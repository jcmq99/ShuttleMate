import 'package:flutter/material.dart';
import '../models/shuttle.dart';

class ShuttleCard extends StatelessWidget {
  final Shuttle shuttle;
  final VoidCallback? onTap;

  const ShuttleCard({
    super.key,
    required this.shuttle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFDBEAFE),
          child: Icon(
            Icons.directions_bus,
            color: Color(0xFF2563EB),
          ),
        ),
        title: Text(
          shuttle.route,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${shuttle.time} · ${shuttle.day}\n${shuttle.stop}',
        ),
        trailing: const Icon(Icons.chevron_right),
        isThreeLine: true,
        onTap: onTap,
      ),
    );
  }
}// REUSABLE SHUTTLE INFORMATION CARD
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
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFE8EDF4),
        ),
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F1FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF2563EB),
              size: 23,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF17324D),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// REUSABLE STATISTICS CARD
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
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE8EDF4),
        ),
      ),

      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                const Icon(
                  Icons.schedule,
                  color: Color(0xFF2563EB),
                  size: 26,
                ),

                const SizedBox(height: 8),

                Text(
                  '$totalDepartures',
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF17324D),
                  ),
                ),

                const Text(
                  'Departures',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Container(
            height: 65,
            width: 1,
            color: Colors.grey.shade200,
          ),

          Expanded(
            child: Column(
              children: [
                const Icon(
                  Icons.alt_route,
                  color: Color(0xFF2563EB),
                  size: 26,
                ),

                const SizedBox(height: 8),

                Text(
                  '$totalRoutes',
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF17324D),
                  ),
                ),

                const Text(
                  'Total Routes',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// REUSABLE DEPARTURE SCHEDULE CARD
class ShuttleScheduleCard extends StatelessWidget {
  final Shuttle shuttle;

  const ShuttleScheduleCard({
    super.key,
    required this.shuttle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFE8EDF4),
        ),
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F1FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.access_time,
              color: Color(0xFF2563EB),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shuttle.time,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF17324D),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  shuttle.day,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 21,
          ),
        ],
      ),
    );
  }
}
