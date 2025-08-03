// FILE: lib/citizen/widgets/captured_photo_card.dart
import 'dart:io';

import 'package:flutter/material.dart';

class CapturedPhotoCard extends StatelessWidget {
  final String imagePath;
  final VoidCallback onRemove;

  const CapturedPhotoCard({
    Key? key,
    required this.imagePath,
    required this.onRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.file(
            File(imagePath),
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.black54,
            child: IconButton(
              icon: const Icon(Icons.close, size: 18, color: Colors.white),
              onPressed: onRemove,
            ),
          ),
        ),
      ],
    );
  }
}
