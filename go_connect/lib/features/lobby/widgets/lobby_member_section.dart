import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

class LobbyMembersDropdown extends StatefulWidget {
  final List<String> members;

  const LobbyMembersDropdown({
    super.key,
    required this.members,
  });

  @override
  State<LobbyMembersDropdown> createState() => _LobbyMembersDropdownState();
}

class _LobbyMembersDropdownState extends State<LobbyMembersDropdown>
    with SingleTickerProviderStateMixin {
  bool isOpen = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
      child: Column(
        children: [
          // HEADER
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              setState(() => isOpen = !isOpen);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: AppColors.surfaceDark,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Text(
                    "Members",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "${widget.members.length}",
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: isOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // DROPDOWN BODY
          AnimatedCrossFade(
            firstChild: const SizedBox(),
            secondChild: _MembersBody(members: widget.members),
            crossFadeState:
                isOpen ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }
}
class _MembersBody extends StatelessWidget {
  final List<String> members;

  const _MembersBody({required this.members});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SizedBox(
        height: 95,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: members.length + 1,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            if (index == 0) return _AddMemberButton();
            return _MemberAvatar(image: members[index - 1]);
          },
        ),
      ),
    );
  }
}

class _AddMemberButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.limePrimary),
          ),
          child: const Icon(Icons.add, color: AppColors.limePrimary),
        ),
        const SizedBox(height: 6),
        const Text(
          "Invite",
          style: TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}

class _MemberAvatar extends StatelessWidget {
  final String image;

  const _MemberAvatar({required this.image});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(backgroundColor: const Color.fromARGB(255, 68, 66, 66),
              radius: 28,
              backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=11",
),
            ),
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 2),
                ),
              ),
            )
          ],
        ),
        const SizedBox(height: 6),
        const SizedBox(
          width: 55,
          child: Text(
            "User",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 11),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
