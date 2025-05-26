import 'package:flutter/material.dart';

import '../config/extensions.dart';
import '../config/theme.dart';
import 'inputs/text_input.dart';

class MessagesListWidget extends StatelessWidget {
  const MessagesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemBuilder: (_, i) {
              final isMe = i % 3 == 0;
              return Align(
                alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                      isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${isMe ? '' : 'Ayub Alam'} 02:00 PM',
                      style: context.textTheme.labelSmall?.copyWith(
                        height: 1,
                        fontSize: 9,
                        color: ColorConstants.textColor,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Container(
                      constraints: BoxConstraints(
                        maxWidth: context.screenWidth * 0.75,
                      ),
                      decoration: BoxDecoration(
                        color: isMe ? Colors.blue : Colors.green,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 12,
                      ),
                      child: Text(
                        'this is the message from the user which will be shown in the chat',
                        style: context.textTheme.labelSmall?.copyWith(
                          height: 1.3,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (_, i) => const SizedBox(height: 6),
            itemCount: 20,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextInput(hintText: 'Type message to send...'),
        ),
      ],
    );
  }
}
