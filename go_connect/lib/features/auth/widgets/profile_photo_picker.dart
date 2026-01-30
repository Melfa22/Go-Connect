import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';

class ProfilePhotoPicker extends StatelessWidget {
  final File? image;
  final VoidCallback onPick;

  const ProfilePhotoPicker({
    super.key,
    required this.image,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onPick,
        child: Stack(
          children: [
            Container(
              width: 116,
              height: 116,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFB6FF3B), // lime
                    Color(0xFF00FFD1), // cyan
                    Color(0xFF8A2BE2), // purple
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.limePrimary.withValues(alpha:  0.25),
                    blurRadius: 18,
                    spreadRadius: 2,
                  )
                ],
              ),
              padding: const EdgeInsets.all(3), // thickness of gradient border
              child: CircleAvatar(
                backgroundColor: AppColors.backgroundDark,
                backgroundImage: image != null ? FileImage(image!) : null,
                child: image == null
                    ? const Icon(
                        Icons.person_rounded,
                        size: 50,
                        color: Colors.white54,
                      )
                    : null,
              ),
            ),

            Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.limePrimary,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(7),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  size: 18,
                  color: Colors.black,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
