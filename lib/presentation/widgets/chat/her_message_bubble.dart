import 'package:flutter/material.dart';

class HerMessageBubble extends StatelessWidget {
  final int? itemIndex;
  final int? totalItems;
  final int? showEveryHerMessage;

  const HerMessageBubble({
    super.key,
    this.itemIndex,
    this.totalItems,
    this.showEveryHerMessage,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10, bottom: 2),
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Mensaje de ella',
              style: TextStyle(color: colors.onSecondary),
            ),
          ),
        ),
        if (_shouldShowImage(itemIndex, totalItems))
          _ImageBubble(colors: colors),
        Text(
          '${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}',
          style: TextStyle(fontSize: 10, color: colors.primary),
        ),
      ],
    );
  }

  bool _shouldShowImage(int? index, int? total) {
    // Guard for missing values
    if (index == null || total == null) return false;

    // If a frequency is provided, show image only every N-th "her" message.
    if (showEveryHerMessage != null && showEveryHerMessage! > 0) {
      // her messages are at odd global indices; compute herMessageIndex (0-based)
      final herIndex = index ~/ 2;
      return herIndex % showEveryHerMessage! == 0 && index < total - 1;
    }

    // Default policy: show image for her messages (odd global indices), except last
    return index.isOdd && index < total - 1;
  }
}

class _ImageBubble extends StatelessWidget {
  const _ImageBubble({super.key, required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg',
        width: size.width * 0.7,
        height: 150,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: size.width * 0.7,
            height: 150,
            padding: const EdgeInsets.all(10),
            color: colors.surface,
            child: const Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }
}
