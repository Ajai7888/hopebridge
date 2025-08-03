// FILE: shared/widgets/photo_preview.dart

import 'dart:io';
import 'package:flutter/material.dart';

class PhotoPreview extends StatelessWidget {
  final File imageFile;
  final VoidCallback? onRemove;

  const PhotoPreview({super.key, required this.imageFile, this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.file(
            imageFile,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 200,
          ),
        ),
        if (onRemove != null)
          IconButton(
            icon: const Icon(Icons.cancel, color: Colors.red),
            onPressed: onRemove,
          ),
      ],
    );
  }
}
