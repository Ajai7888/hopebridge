// FILE: /lib/admin/widgets/rescue_status_chip.dart
import 'package:flutter/material.dart';

class RescueStatusChip extends StatelessWidget {
  final String status;

  const RescueStatusChip({super.key, required this.status});

  Color _getColor() {
    switch (status.toLowerCase()) {
      case 'rescued':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        status.toUpperCase(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      backgroundColor: _getColor(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    );
  }
}
