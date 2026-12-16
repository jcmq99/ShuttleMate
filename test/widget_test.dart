import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:shuttle_times/main.dart';
import 'package:shuttle_times/models/shuttle.dart';
import 'package:shuttle_times/services/shuttle_storage.dart';
import 'package:shuttle_times/screens/about_screen.dart';
import 'package:shuttle_times/screens/shuttle_list_screen.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Shuttle createTestShuttle() {
    return Shuttle(
      route: 'KICT - KAED',
      time: '09:30',
      day: 'Monday',
      stop: 'KICT Main Entrance',
      busType: 'Van',
    );
  }

  // TEST 1: Application launch
  testWidgets('ShuttleMate launches successfully', (tester) async {
    await tester.pumpWidget(const ShuttleTimesApp());
    await tester.pumpAndSettle();

    expect(find.text('ShuttleMate'), findsWidgets);
    expect(find.byType(ShuttleListScreen), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  // TEST 2: Bottom navigation
  testWidgets('Bottom navigation displays both destinations', (tester) async {
    await tester.pumpWidget(const ShuttleTimesApp());
    await tester.pumpAndSettle();

    expect(find.text('Shuttles'), findsWidgets);
    expect(find.text('About'), findsWidgets);
  });

  // TEST 3: About screen navigation
  testWidgets('User can navigate to About and back', (tester) async {
    await tester.pumpWidget(const ShuttleTimesApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    expect(find.byType(AboutScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.directions_bus).last);
    await tester.pumpAndSettle();

    expect(find.byType(ShuttleListScreen), findsOneWidget);
  });

  // TEST 4: Model serialization
  test('Shuttle model converts correctly to JSON', () {
    final shuttle = createTestShuttle();
    final json = shuttle.toJson();

    expect(json['route'], 'KICT - KAED');
    expect(json['time'], '09:30');
    expect(json['day'], 'Monday');
    expect(json['stop'], 'KICT Main Entrance');
    expect(json['busType'], 'Van');
  });

  // TEST 5: Model deserialization
  test('Shuttle model converts correctly from JSON', () {
    final original = createTestShuttle();
    final restored = Shuttle.fromJson(original.toJson());

    expect(restored.route, original.route);
    expect(restored.time, original.time);
    expect(restored.day, original.day);
    expect(restored.stop, original.stop);
    expect(restored.busType, original.busType);
  });

  // TEST 6: Create and retrieve stored data
  test('Shuttle schedules can be saved and retrieved', () async {
    final shuttle = createTestShuttle();

    await ShuttleStorage.saveShuttles([shuttle]);

    final loaded = await ShuttleStorage.loadShuttles();

    expect(loaded.length, 1);
    expect(loaded.first.toJson(), shuttle.toJson());
  });

  // TEST 7: Update stored data
  test('Updated shuttle information is retained', () async {
    final shuttle = createTestShuttle();

    await ShuttleStorage.saveShuttles([shuttle]);

    shuttle.route = 'KICT - AIKOL';
    shuttle.time = '11:30';

    await ShuttleStorage.saveShuttles([shuttle]);

    final loaded = await ShuttleStorage.loadShuttles();

    expect(loaded.length, 1);
    expect(loaded.first.route, 'KICT - AIKOL');
    expect(loaded.first.time, '11:30');
  });

  // TEST 8: Delete stored data
  test('Deleted shuttle schedules do not reappear', () async {
    await ShuttleStorage.saveShuttles([createTestShuttle()]);

    await ShuttleStorage.saveShuttles([]);

    final loaded = await ShuttleStorage.loadShuttles();

    expect(loaded, isEmpty);
  });
}
