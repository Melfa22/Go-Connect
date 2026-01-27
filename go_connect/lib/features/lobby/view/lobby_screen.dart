import 'package:flutter/material.dart';
import 'package:go_connect/features/lobby/widgets/chat_message.dart';
import 'package:go_connect/features/lobby/widgets/lobby_appbar.dart';
import 'package:go_connect/features/lobby/widgets/lobby_info_section.dart';
import 'package:go_connect/features/lobby/widgets/lobby_member_section.dart';
import 'package:go_connect/features/lobby/widgets/message_inputbar.dart';

class LobbyScreen
    extends
        StatefulWidget {
  final String title;
  final String category;
  final String description;
  final String time;
  final String location;
  final List<
    String
  >
  participants;

  const LobbyScreen({
    super.key,
    required this.title,
    required this.category,
    required this.description,
    required this.time,
    required this.location,
    required this.participants,
  });

  @override
  State<
    LobbyScreen
  >
  createState() => _LobbyScreenState();
}

class _LobbyScreenState
    extends
        State<
          LobbyScreen
        > {
  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // ✅ TOP BAR
              LobbyAppBar(
                lobbyName: widget.title,
                category: widget.category,
                onBack: () => Navigator.pop(
                  context,
                ),
                onMenuTap: () {},
              ),
          
              // ✅ EVENT / LOBBY INFO
              LobbyInfoSection(
                title: widget.title,
                description: widget.description,
                eventName: widget.category,
                date: "Upcoming Event",
                time: widget.time,
                location: widget.location,
              ),
          
              // ✅ MEMBERS DROPDOWN
              LobbyMembersDropdown(
                members: widget.participants,
              ),
          
              // ✅ CHAT AREA
              const Expanded(
                child: ChatMessageBubble(),
              ),
          
              // ✅ INPUT BAR
              const MessageInputBar(),
            ],
          ),
        ),
      ),
    );
  }
}
