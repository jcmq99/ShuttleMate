
import 'package:flutter/material.dart';
import '../models/shuttle.dart';
import '../widgets/shuttle_card.dart';

class ShuttleDetailScreen extends StatelessWidget {
  final Shuttle shuttle;
  final List<Shuttle> allShuttles;

  const ShuttleDetailScreen({
    super.key,
    required this.shuttle,
    this.allShuttles = const [],
  });

  @override
  Widget build(BuildContext context) {

    // Get all departures belonging to the selected route
    final routeSchedules = (allShuttles.isEmpty
            ? [shuttle]
            : allShuttles
                .where((item) => item.route == shuttle.route)
                .toList())
        .toList()
      ..sort((a, b) => a.time.compareTo(b.time));

    // Count all unique routes
    final totalRoutes = allShuttles.isEmpty
        ? 1
        : allShuttles.map((item) => item.route).toSet().length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Shuttle Details',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ROUTE HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF2563EB),
                    Color(0xFF1D4ED8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.directions_bus,
                    color: Colors.white,
                    size: 35,
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'SHUTTLE ROUTE',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    shuttle.route,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Campus Shuttle Service',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ROUTE INFORMATION
            const Text(
              'Route Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17324D),
              ),
            ),

            const SizedBox(height: 14),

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

            const SizedBox(height: 15),

            // STATISTICS
            ShuttleStatsCard(
              totalDepartures: routeSchedules.length,
              totalRoutes: totalRoutes,
            ),

            const SizedBox(height: 25),

            // DEPARTURE SCHEDULE
            const Text(
              'Departure Schedule',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17324D),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Available departure times for this route',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 15),

            ...routeSchedules.map(
              (item) => ShuttleScheduleCard(
                shuttle: item,
              ),
            ),

            const SizedBox(height: 15),

            // INFORMATION NOTE
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFE5F1FF),
                borderRadius: BorderRadius.circular(14),
              ),

              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Color(0xFF2563EB),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      'Please arrive at the boarding stop '
                      'a few minutes before the scheduled departure.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF245078),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
