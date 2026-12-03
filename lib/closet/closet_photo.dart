import 'dart:io';

import 'package:material_ui/material_ui.dart';

/// Displays a saved closet photo and degrades gracefully if its file is gone.
class ClosetPhoto extends StatelessWidget {
  const ClosetPhoto({super.key, required this.path, this.fit = BoxFit.cover});

  final String path;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => Image.file(
    File(path),
    fit: fit,
    errorBuilder: (context, error, stackTrace) => ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.checkroom_outlined, size: 32)),
    ),
  );
}
