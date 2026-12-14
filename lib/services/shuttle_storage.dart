import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/shuttle.dart';
import '../data/shuttles.dart';

class ShuttleStorage {
  static const String _storageKey = 'shuttle_schedules';

  // Save shuttle schedules to local storage.
  static Future<void> saveShuttles(List<Shuttle> shuttles) async {
    final prefs = await SharedPreferences.getInstance();

    final String jsonData = jsonEncode(
      shuttles.map((shuttle) => shuttle.toJson()).toList(),
    );

    final success = await prefs.setString(_storageKey, jsonData);

    if (!success) {
      throw StateError('Unable to save shuttle schedules.');
    }
  }

  // Load shuttle schedules from local storage.
  static Future<List<Shuttle>> loadShuttles() async {
    final prefs = await SharedPreferences.getInstance();

    final String? jsonData = prefs.getString(_storageKey);

    // Use sample schedules only on the first launch.
    if (jsonData == null) {
      final initialShuttles = sampleShuttles
          .map((shuttle) => Shuttle.fromJson(shuttle.toJson()))
          .toList();

      await saveShuttles(initialShuttles);

      return initialShuttles;
    }

    final List<dynamic> decodedData = jsonDecode(jsonData);

    return decodedData
        .map((item) => Shuttle.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
