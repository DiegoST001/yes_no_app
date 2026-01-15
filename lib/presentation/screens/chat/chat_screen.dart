import 'package:flutter/material.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';

class ChatScreen extends StatelessWidget {
  final void Function(Brightness)? onBrightnessChanged;
  final void Function(int)? onSelectedTheme;
  const ChatScreen({super.key, this.onBrightnessChanged, this.onSelectedTheme});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: EdgeInsets.all(3.0),
          child: CircleAvatar(
            maxRadius: 1,
            minRadius: 0.5,
            backgroundImage: NetworkImage(
              'https://predis.ai/top-instagram-accounts/arianagrande.jpeg',
            ),
          ),
        ),
        title: const Text(
          'Ariana Grande-Butera ❤️',
          style: TextStyle(fontSize: 20),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              final brightness = Theme.of(context).brightness == Brightness.dark
                  ? Brightness.light
                  : Brightness.dark;
              onBrightnessChanged?.call(brightness);
            },
            icon: Icon(Icons.brightness_6),
          ),

          // Popup dinámico con todos los temas definidos en AppTheme
          PopupMenuButton<int>(
            icon: const Icon(Icons.palette),
            onSelected: (index) {
              onSelectedTheme?.call(index);
            },
            itemBuilder: (context) => AppTheme.availableSeeds
                .asMap()
                .entries
                .map(
                  (entry) => PopupMenuItem<int>(
                    value: entry.key,
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: entry.value,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: Colors.black12),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(AppTheme.seedName(entry.value)),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
        iconTheme: IconThemeData(color: colors.primary),
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  // const _ChatView({
  //   super.key,
  // });
  final int itemCount = 100;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: itemCount,
                itemBuilder: (context, index) {
                  final isMe =
                      index % 2 ==
                      0; // Alterna entre tus mensajes y los de ella

                  return Align(
                    alignment: isMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: isMe
                        ? const MyMessageBubble()
                        : HerMessageBubble(
                            itemIndex: index,
                            totalItems: itemCount,
                            showEveryHerMessage:
                                3, // example: show each 3rd her message
                          ),
                  );
                },
              ),
            ),
            // Text('Hola'),
          ],
        ),
      ),
    );
  }
}
