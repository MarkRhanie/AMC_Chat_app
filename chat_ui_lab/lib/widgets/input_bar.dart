import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final Function(String) onSendMessage;
  const InputBar({Key? key, required this.onSendMessage}) : super(key: key);

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _textController.text.trim();
    if (text.isNotEmpty) {
      widget.onSendMessage(text);
      _textController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Access the app's theme for consistent and elegant colors.
    final theme = Theme.of(context);

    return Padding(
      // Use EdgeInsets.fromLTRB for precise control over padding.
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'Type your message...',
                // Use a subtle fill color for the text field.
                filled: true,
                fillColor: theme.colorScheme.surfaceVariant.withOpacity(0.7),
                // A border with no underline for a cleaner look.
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none, // Removes the border outline.
                ),
              ),
              onSubmitted: (value) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            onPressed: _sendMessage,
            mini: true,
            // Use the primary theme color for the button.
            backgroundColor: theme.colorScheme.primary,
            // Use a contrasting color for the icon.
            foregroundColor: theme.colorScheme.onPrimary,
            elevation: 1, // Softer shadow for a more modern feel.
            child: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }
}
