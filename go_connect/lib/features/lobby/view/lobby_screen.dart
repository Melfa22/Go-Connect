import 'package:flutter/material.dart';
import 'package:go_connect/features/lobby/widgets/chat_message.dart';
import 'package:go_connect/features/lobby/widgets/lobby_appbar.dart';
import 'package:go_connect/features/lobby/widgets/lobby_info_section.dart';
import 'package:go_connect/features/lobby/widgets/lobby_member_section.dart';
import 'package:go_connect/features/lobby/widgets/message_inputbar.dart';

class LobbyScreen extends StatefulWidget {
  final String title;
  final String category;
  final String description;
  final String time;
  final String location;
  final List<String> participants;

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
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen>
    with WidgetsBindingObserver {

  final ScrollController _scrollController = ScrollController();
  bool isCollapsed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.dispose();
    super.dispose();
  }

  /// 🔥 Detect keyboard open
  @override
  void didChangeMetrics() {
    final keyboardOpen =
        // ignore: deprecated_member_use
        WidgetsBinding.instance.window.viewInsets.bottom > 0;

    if (keyboardOpen) {
      _scrollController.animateTo(
        260, // height of lobby section
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      setState(() => isCollapsed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [

            /// 🔹 SCROLL AREA
            Expanded(
              child: NotificationListener<ScrollNotification>(
                onNotification: (scroll) {
                  if (_scrollController.offset > 200 && !isCollapsed) {
                    setState(() => isCollapsed = true);
                  } else if (_scrollController.offset < 80 && isCollapsed) {
                    setState(() => isCollapsed = false);
                  }
                  return false;
                },
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [

                    /// 🔹 LOBBY BAR
                    SliverToBoxAdapter(
                      child: LobbyAppBar(
                        lobbyName: widget.title,
                        category: widget.category,
                        onBack: () => Navigator.pop(context),
                        onMenuTap: () {},
                      ),
                    ),

                    /// 🔹 LOBBY INFO
                    SliverToBoxAdapter(
                      child: LobbyInfoSection(
                        title: widget.title,
                        description: widget.description,
                        eventName: widget.category,
                        date: "Upcoming Event",
                        time: widget.time,
                        location: widget.location,
                      ),
                    ),

                    /// 🔹 MEMBERS
                    SliverToBoxAdapter(
                      child: LobbyMembersDropdown(
                        members: widget.participants,
                      ),
                    ),

                    /// 🔹 ARROW (only when collapsed)
                    if (isCollapsed)
                      SliverToBoxAdapter(
                        child: GestureDetector(
                          onTap: () {
                            _scrollController.animateTo(
                              0,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Center(
                              child: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 30,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),

                    /// 🔹 CHAT AREA
                    SliverFillRemaining(
                      hasScrollBody: true,
                      child: ChatMessageBubble(),
                    ),
                  ],
                ),
              ),
            ),

            /// 🔹 INPUT BAR
            Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.top,
              ),
              child: const MessageInputBar(),
            ),
          ],
        ),
      ),
    );
  }
} 