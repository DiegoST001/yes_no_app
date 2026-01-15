import 'package:flutter/material.dart';

class MyMessageBubble extends StatelessWidget {
  const MyMessageBubble({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10, bottom: 2),
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Mi mensaje',
              style: TextStyle(color: colors.onPrimary),
            ),
          ),
        ),
        Text(
          '${DateTime.now().hour}:${DateTime.now().minute}',
          style: TextStyle(fontSize: 10, color: colors.primary),
        ),
      ],
    );
  }
}
