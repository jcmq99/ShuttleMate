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
}