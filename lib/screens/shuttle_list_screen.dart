import 'package:flutter/material.dart';

import '../models/shuttle.dart';
import '../services/shuttle_storage.dart';
import '../widgets/shuttle_card.dart';
import 'shuttle_detail_screen.dart';
import 'add_edit_shuttle_screen.dart';

class ShuttleListScreen extends StatefulWidget {
  const ShuttleListScreen({super.key});

  @override
  State<ShuttleListScreen> createState() => _ShuttleListScreenState();
}

class _ShuttleListScreenState extends State<ShuttleListScreen> {
  List<Shuttle> _shuttles = [];

  bool _isLoading = true;
  bool _isSaving = false;
  bool _loadFailed = false;

  String _searchQuery = '';
  String _sortBy = 'time';

  @override
  void initState() {
    super.initState();
    _loadShuttles();
  }

  // Load saved schedules when the screen starts.
  Future<void> _loadShuttles() async {
    setState(() {
      _isLoading = true;
      _loadFailed = false;
    });

    try {
      final savedShuttles = await ShuttleStorage.loadShuttles();

      if (!mounted) return;

      setState(() {
        _shuttles = savedShuttles;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _loadFailed = true;
      });
    }
  }

  // Save and display the updated schedules.
  Future<bool> _saveShuttles(List<Shuttle> updatedShuttles) async {
    if (_isSaving) return false;

    setState(() {
      _isSaving = true;
    });

    try {
      await ShuttleStorage.saveShuttles(updatedShuttles);

      if (!mounted) return false;

      setState(() {
        _shuttles = updatedShuttles;
      });

      return true;
    } catch (error) {
      if (!mounted) return false;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to save shuttle schedules.')),
      );

      return false;
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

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

  bool _operatesOn(Shuttle shuttle, int weekday) {
    const days = [
      'monday',
      'tuesday',
      'wednesday',
      'thursday',
      'friday',
      'saturday',
      'sunday',
    ];

    final value = shuttle.day.toLowerCase().trim();

    if (value == 'daily' || value == 'every day') {
      return true;
    }

    final currentDay = days[weekday - 1];

    // Handle a single day.
    if (value == currentDay) {
      return true;
    }

    // Handle ranges, e.g. Monday - Friday.
    final parts = value.split('-');

    if (parts.length == 2) {
      final start = days.indexOf(parts[0].trim());
      final end = days.indexOf(parts[1].trim());

      if (start != -1 && end != -1) {
        final current = weekday - 1;

        return start <= end
            ? current >= start && current <= end
            : current >= start || current <= end;
      }
    }

    // Handle multiple days, e.g. Monday, Wednesday, Friday.
    return value
        .split(RegExp(r'[,/]+'))
        .map((day) => day.trim())
        .contains(currentDay);
  }

  // Find the next upcoming shuttle
  // Find the next upcoming shuttle for today only.
  Shuttle? get _nextShuttle {
    final now = DateTime.now();

    Shuttle? next;
    DateTime? earliest;

    for (final shuttle in _shuttles) {
      // Check whether the shuttle operates today.
      if (!_operatesOn(shuttle, now.weekday)) {
        continue;
      }

      // Convert shuttle time into hour and minute.
      final parts = shuttle.time.split(':');

      if (parts.length != 2) continue;

      final hour = int.tryParse(parts[0]);
      final minute = int.tryParse(parts[1]);

      if (hour == null ||
          minute == null ||
          hour < 0 ||
          hour > 23 ||
          minute < 0 ||
          minute > 59) {
        continue;
      }

      // Create today's departure time.
      final departure = DateTime(now.year, now.month, now.day, hour, minute);

      // Ignore departures that have already passed.
      if (departure.isBefore(now)) {
        continue;
      }

      // Find the earliest upcoming departure.
      if (earliest == null || departure.isBefore(earliest)) {
        earliest = departure;
        next = shuttle;
      }
    }

    return next;
  }

  // Details screen
  Future<void> _openDetails(Shuttle shuttle) async {
    if (_isSaving) return;

    final result = await Navigator.push<Object?>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ShuttleDetailScreen(shuttle: shuttle, allShuttles: _shuttles),
      ),
    );

    if (!mounted) return;

    final index = _shuttles.indexOf(shuttle);

    if (index == -1) return;

    if (result == 'deleted') {
      final updatedShuttles = List<Shuttle>.of(_shuttles);
      updatedShuttles.removeAt(index);

      final saved = await _saveShuttles(updatedShuttles);

      if (!mounted || !saved) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Shuttle deleted successfully!')),
      );
    } else if (result is Shuttle) {
      final updatedShuttles = List<Shuttle>.of(_shuttles);
      updatedShuttles[index] = result;

      final saved = await _saveShuttles(updatedShuttles);

      if (!mounted || !saved) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Shuttle updated successfully!')),
      );
    }
  }

  // Add Shuttle screen
  Future<void> _addShuttle() async {
    if (_isLoading || _isSaving || _loadFailed) return;

    final newShuttle = await Navigator.push<Shuttle>(
      context,
      MaterialPageRoute(builder: (context) => const AddEditShuttleScreen()),
    );

    if (!mounted) return;

    if (newShuttle != null) {
      final updatedShuttles = [..._shuttles, newShuttle];

      final saved = await _saveShuttles(updatedShuttles);

      if (!mounted || !saved) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Shuttle added successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_loadFailed) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Unable to load shuttle schedules.'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loadShuttles,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final filteredShuttles = _filteredShuttles;
    final nextShuttle = _nextShuttle;
    final today = DateTime.now().weekday;

    final todayCount = _shuttles
        .where((shuttle) => _operatesOn(shuttle, DateTime.now().weekday))
        .length;

    return Scaffold(
      body: Column(
        children: [
          // Search and sorting
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    decoration: const InputDecoration(
                      hintText: 'Search shuttle routes',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'Sort schedules',
                  icon: const Icon(Icons.sort),
                  onSelected: (value) {
                    setState(() {
                      _sortBy = value;
                    });
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'time', child: Text('Sort by time')),
                    PopupMenuItem(value: 'route', child: Text('Sort by route')),
                  ],
                ),
              ],
            ),
          ),

          // Statistics card (E3)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.directions_bus),
                title: Text('${_shuttles.length} shuttle schedules'),
                subtitle: Text('$todayCount operating today'),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // List heading
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  'Shuttle Schedules',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(_sortBy == 'time' ? 'By time' : 'By route'),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Empty state
          Expanded(
            child: filteredShuttles.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.search_off, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          _shuttles.isEmpty
                              ? 'No shuttle schedules yet'
                              : 'No matching shuttles found',
                        ),
                        Text(
                          _shuttles.isEmpty
                              ? 'Tap + to add a shuttle'
                              : 'Try another search',
                        ),
                      ],
                    ),
                  )
                : _sortBy == 'route'
                ? ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 80),
                    itemCount: filteredShuttles.length,
                    itemBuilder: (context, index) {
                      final shuttle = filteredShuttles[index];

                      return ShuttleCard(
                        shuttle: shuttle,
                        isNext: shuttle == nextShuttle,
                        onTap: () => _openDetails(shuttle),
                      );
                    },
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 80),
                    children: [
                      for (int offset = 0; offset < 7; offset++)
                        Builder(
                          builder: (context) {
                            final day = (today - 1 + offset) % 7 + 1;

                            final dayShuttles = filteredShuttles
                                .where((shuttle) => _operatesOn(shuttle, day))
                                .toList();

                            if (dayShuttles.isEmpty) {
                              return const SizedBox.shrink();
                            }

                            const dayNames = [
                              'Monday',
                              'Tuesday',
                              'Wednesday',
                              'Thursday',
                              'Friday',
                              'Saturday',
                              'Sunday',
                            ];

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 16,
                                    bottom: 8,
                                    left: 4,
                                  ),
                                  child: Text(
                                    offset == 0
                                        ? '${dayNames[day - 1]} (Today)'
                                        : offset == 1
                                        ? '${dayNames[day - 1]} (Tomorrow)'
                                        : dayNames[day - 1],
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),

                                ...dayShuttles.map((shuttle) {
                                  return ShuttleCard(
                                    shuttle: shuttle,
                                    isNext: shuttle == nextShuttle,
                                    onTap: () => _openDetails(shuttle),
                                  );
                                }),
                              ],
                            );
                          },
                        ),
                    ],
                  ),
          ),
        ],
      ),

      // Add shuttle button
      floatingActionButton: FloatingActionButton(
        onPressed: _isSaving ? null : _addShuttle,
        tooltip: 'Add Shuttle',
        child: const Icon(Icons.add),
      ),
    );
  }
}
