// FILE: /lib/admin/screens/match_result_screen.dart
import 'package:flutter/material.dart';

class MatchResultScreen extends StatelessWidget {
  final bool isMatch;
  final String childName;
  final String imageUrl;

  const MatchResultScreen({
    super.key,
    required this.isMatch,
    required this.childName,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isMatch ? Colors.green.shade50 : Colors.red.shade50,
      appBar: AppBar(title: const Text('Match Result')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 60, backgroundImage: NetworkImage(imageUrl)),
            const SizedBox(height: 24),
            Text(
              isMatch ? 'Match Found!' : 'No Match Found',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isMatch ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 12),
            if (isMatch)
              Text(
                'This child matches with $childName. Please proceed with verification.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              )
            else
              const Text(
                'No biometric or visual match was found. The child remains unidentified.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: isMatch ? Colors.green : Colors.red,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
              child: const Text(
                'Back to Dashboard',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
