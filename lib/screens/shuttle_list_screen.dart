import 'package:flutter/material.dart';
import '../models/shuttle.dart';
import '../data/shuttles.dart';
import '../widgets/shuttle_card.dart';
import '../widgets/next_shuttle_card.dart';
import 'shuttle_detail_screen.dart';
import 'add_edit_shuttle_screen.dart';

class ShuttleListScreen extends StatefulWidget {
  const ShuttleListScreen({super.key});

  @override
  State<ShuttleListScreen> createState() =>
      _ShuttleListScreenState();
}

class _ShuttleListScreenState extends State<ShuttleListScreen> {
  final List<Shuttle> _shuttles = List.of(sampleShuttles);

  String _searchQuery = '';
  String _sortBy = 'time';

  // Get filtered and sorted shuttles.
  List<Shuttle> get _filteredShuttles {
    final query = _searchQuery.toLowerCase().trim();

    final result = _shuttles.where((shuttle) {
      return shuttle.route.toLowerCase().contains(query) ||
          shuttle.stop.toLowerCase().contains(query) ||
          shuttle.day.toLowerCase().contains(query);
    }).toList();

    if (_sortBy == 'time') {
      result.sort((a, b) => a.time.compareTo(b.time));
    } else {
      result.sort((a, b) => a.route.compareTo(b.route));
    }

    return result;
  }

  // Check whether a shuttle operates on the given day.
  bool _operatesOn(Shuttle shuttle, int weekday) {
    const days = [
      'mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'
    ];

    final value = shuttle.day.toLowerCase().trim();

    if (value == 'daily' || value == 'every day') {
      return true;
    }

    final parts = value.split('-');

    if (parts.length == 2) {
      final start = days.indexWhere(
        (day) => parts[0].trim().startsWith(day),
      );

      final end = days.indexWhere(
        (day) => parts[1].trim().startsWith(day),
      );

      if (start >= 0 && end >= 0) {
        final current = weekday - 1;

        return start <= end
            ? current >= start && current <= end
            : current >= start || current <= end;
      }
    }

    return value.split(RegExp(r'[,/ ]+')).any(
      (day) => day.startsWith(days[weekday - 1]),
    );
  }

  // Find the next upcoming shuttle.
  Shuttle? get _nextShuttle {
    final now = DateTime.now();

    Shuttle? next;
    DateTime? earliest;

    for (final shuttle in _shuttles) {
      final parts = shuttle.time.split(':');

      if (parts.length != 2) continue;

      final hour = int.tryParse(parts[0]);
      final minute = int.tryParse(parts[1]);

      if (hour == null || minute == null ||
          hour < 0 || hour > 23 ||
          minute < 0 || minute > 59) {
        continue;
      }

      for (int offset = 0; offset <= 7; offset++) {
        final departure = DateTime(
          now.year,
          now.month,
          now.day + offset,
          hour,
          minute,
        );

        if (!_operatesOn(shuttle, departure.weekday)) {
          continue;
        }

        if (departure.isBefore(now)) continue;

        if (earliest == null ||
            departure.isBefore(earliest)) {
          earliest = departure;
          next = shuttle;
        }

        break;
      }
    }

    return next;
  }

  // Navigate to Details screen.
  void _openDetails(Shuttle shuttle) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ShuttleDetailScreen(
          shuttle: shuttle,
          allShuttles: _shuttles,
        ),
      ),
    );
  }

  // Navigate to Add Shuttle screen.
  Future<void> _addShuttle() async {
    final newShuttle = await Navigator.push<Shuttle>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddEditShuttleScreen(),
      ),
    );

    if (!mounted) return;

    if (newShuttle != null) {
      setState(() {
        _shuttles.add(newShuttle);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shuttle added successfully!'),
        ),
      );
    }
  }

  // Reusable statistics card.
  Widget _buildStatCard(
    String label,
    int value,
    IconData icon,
  ) {
    return Expanded(
      child: Card(
        color: Colors.white,
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: const Color(0xFF2563EB),
              ),
              const SizedBox(height: 10),
              Text(
                '$value',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17324D),
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredShuttles = _filteredShuttles;
    final nextShuttle = _nextShuttle;

    final todayCount = _shuttles.where(
      (shuttle) => _operatesOn(
        shuttle,
        DateTime.now().weekday,
      ),
    ).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),

        children: [
          // SEARCH AND SORT
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search shuttle routes...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFDBEAFE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: PopupMenuButton<String>(
                  tooltip: 'Sort schedules',
                  icon: const Icon(
                    Icons.tune,
                    color: Color(0xFF2563EB),
                  ),
                  onSelected: (value) {
                    setState(() {
                      _sortBy = value;
                    });
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: 'time',
                      child: Text('Sort by time'),
                    ),
                    PopupMenuItem(
                      value: 'route',
                      child: Text('Sort by route'),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // NEXT SHUTTLE
          if (nextShuttle != null)
            NextShuttleCard(
              shuttle: nextShuttle,
              onTap: () => _openDetails(nextShuttle),
            )
          else
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('No upcoming shuttle available'),
              ),
            ),

          const SizedBox(height: 20),

          // STATISTICS
          Row(
            children: [
              _buildStatCard(
                'Total schedules',
                _shuttles.length,
                Icons.directions_bus,
              ),

              const SizedBox(width: 12),

              _buildStatCard(
                "Today's shuttles",
                todayCount,
                Icons.calendar_today,
              ),
            ],
          ),

          const SizedBox(height: 24),

          // LIST HEADING
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Shuttle Schedules',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF17324D),
                  ),
                ),
              ),
              Text(
                _sortBy == 'time'
                    ? 'By time'
                    : 'By route',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // EMPTY STATE
          if (filteredShuttles.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off,
                    size: 50,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No shuttle schedules found',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

          // SHUTTLE LIST
          ...filteredShuttles.map(
            (shuttle) => ShuttleCard(
              shuttle: shuttle,
              onTap: () => _openDetails(shuttle),
            ),
          ),
        ],
      ),

      // ADD SHUTTLE BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: _addShuttle,
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        tooltip: 'Add Shuttle',
        child: const Icon(Icons.add),
      ),
    );
  }
}