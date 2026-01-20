import 'package:flutter/material.dart';
import '/models/chat_message.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({Key? key, required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define elegant colors for the chat bubbles.
    // Using Theme.of(context) makes your widgets adapt to the overall app theme.
    final userBubbleColor = Theme.of(context).colorScheme.primary.withOpacity(0.9);
    final otherBubbleColor = Theme.of(context).colorScheme.surfaceVariant;

    final isUser = message.isUserMessage;

    return Align(
      // Align bubbles to the right for the user, and to the left for others.
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          // Use the new elegant color scheme.
          color: isUser ? userBubbleColor : otherBubbleColor,
          // A large radius creates a pleasant, pill-shaped bubble.
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          message.text,
          style: TextStyle(
            fontSize: 16, // Adjusted for better readability.
            // Ensure text color is readable against the bubble color.
            color: isUser ? Colors.white : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
