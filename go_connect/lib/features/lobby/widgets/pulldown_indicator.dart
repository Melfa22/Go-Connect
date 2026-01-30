import 'package:flutter/material.dart';

class PullDownIndicator extends StatelessWidget {
  const PullDownIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 28,
            color: Colors.grey.shade400,
          ),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ],
      ),
    );
  }
}
