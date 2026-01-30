import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ChatMessageBubble extends StatefulWidget {
  const ChatMessageBubble({super.key});

  @override
  State<ChatMessageBubble> createState() => _ChatMessageBubbleState();
}

class _ChatMessageBubbleState extends State<ChatMessageBubble> {
  // Dummy messages
  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Hey everyone! 👋',
      'isMe': false,
      'time': DateTime.now().subtract(const Duration(minutes: 15)),
      'avatar': 'A',
    },
    {
      'text': 'Hi! How are you?',
      'isMe': true,
      'time': DateTime.now().subtract(const Duration(minutes: 12)),
      'avatar': 'J',
    },
    {
      'text': 'Excited for today\'s session.',
      'isMe': false,
      'time': DateTime.now().subtract(const Duration(minutes: 10)),
      'avatar': 'B',
    },
    {
      'text': 'Me too! 😄',
      'isMe': true,
      'time': DateTime.now().subtract(const Duration(minutes: 5)),
      'avatar': 'J',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: ListView.builder(
        reverse: true,
        padding: const EdgeInsets.all(8),
        itemCount: _messages.length,
        itemBuilder: (context, index) {
          final msg = _messages[_messages.length - 1 - index];
          return Align(
            alignment:
                msg['isMe'] ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.75),
              decoration: BoxDecoration(
                color: msg['isMe'] ? const Color.fromARGB(255, 84, 84, 84) : const Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(12),
                  topRight: const Radius.circular(12),
                  bottomLeft: Radius.circular(msg['isMe'] ? 12 : 0),
                  bottomRight: Radius.circular(msg['isMe'] ? 0 : 12),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Optional avatar for others
                    if (!msg['isMe'])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: const Color.fromARGB(255, 97, 97, 97),
                          child: Text(
                            msg['avatar'],
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),

                    // Message text + timestamp
                    Flexible(
                      child: Column(
                        crossAxisAlignment: msg['isMe']
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        children: [
                          Text(
                            msg['text'],
                            style: TextStyle(
                               color: msg['isMe'] ? Colors.white : Colors.black,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            DateFormat('hh:mm a').format(msg['time']),
                            style:  TextStyle(
                               color: msg['isMe'] ? Colors.white : Colors.black,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
