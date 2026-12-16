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
    const days = ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'];
    const days = ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'];

    final value = shuttle.day.toLowerCase().trim();

    if (value == 'daily' || value == 'every day') {
      return true;
    }

    final parts = value.split('-');

    if (parts.length == 2) {
      final start = days.indexWhere((day) => parts[0].trim().startsWith(day));
      final start = days.indexWhere((day) => parts[0].trim().startsWith(day));

      final end = days.indexWhere((day) => parts[1].trim().startsWith(day));

      if (start >= 0 && end >= 0) {
        final current = weekday - 1;

        return start <= end
            ? current >= start && current <= end
            : current >= start || current <= end;
      }
    }

    return value
        .split(RegExp(r'[,/ ]+'))
        .any((day) => day.startsWith(days[weekday - 1]));
    return value
        .split(RegExp(r'[,/ ]+'))
        .any((day) => day.startsWith(days[weekday - 1]));
  }

  // Find the next upcoming shuttle
  Shuttle? get _nextShuttle {
    final now = DateTime.now();

    Shuttle? next;
    DateTime? earliest;

    for (final shuttle in _shuttles) {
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

        if (earliest == null || departure.isBefore(earliest)) {
        if (earliest == null || departure.isBefore(earliest)) {
          earliest = departure;
          next = shuttle;
        }

        break;
      }
    }

    return next;
  }

  // Details screen
  Future<void> _openDetails(Shuttle shuttle) async {
    if (_isSaving) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ShuttleDetailScreen(shuttle: shuttle, allShuttles: _shuttles),
        builder: (context) =>
            ShuttleDetailScreen(shuttle: shuttle, allShuttles: _shuttles),
      ),
    );

    if (!mounted) return;

    final index = _shuttles.indexOf(shuttle);

    if (result == 'deleted') {
      if (index != -1) {
        setState(() {
          _shuttles.removeAt(index);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Shuttle deleted successfully!')),
        );
      }
    } else if (result is Shuttle) {
      if (index != -1) {
        setState(() {
          _shuttles[index] = result;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Shuttle updated successfully!')),
        );
      }
    }
  }

  // Add Shuttle screen
  Future<void> _addShuttle() async {
    if (_isLoading || _isSaving || _loadFailed) return;

    final newShuttle = await Navigator.push<Shuttle>(
      context,
      MaterialPageRoute(builder: (context) => const AddEditShuttleScreen()),
      MaterialPageRoute(builder: (context) => const AddEditShuttleScreen()),
    );

    if (!mounted) return;

    if (newShuttle != null) {
      final updatedShuttles = [..._shuttles, newShuttle];

      final saved = await _saveShuttles(updatedShuttles);

      if (!mounted || !saved) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Shuttle added successfully!')),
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

    final todayCount = _shuttles
        .where((shuttle) => _operatesOn(shuttle, DateTime.now().weekday))
        .length;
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
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(_sortBy == 'time' ? 'By time' : 'By route'),
                Text(_sortBy == 'time' ? 'By time' : 'By route'),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Empty state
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
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 80),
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

