import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';

class AddPhotoFab extends StatelessWidget {
  const AddPhotoFab({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: AppColors.limePrimary,
      child: const Icon(Icons.add_a_photo_rounded, color: Colors.black),
      onPressed: () {
        _showAddPhotoOptions(context);
      },
    );
  }

  void _showAddPhotoOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.white),
              title: const Text("Choose from gallery"),
              onTap: () {
                Navigator.pop(context);
                // TODO: integrate image_picker
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.white),
              title: const Text("Take a photo"),
              onTap: () {
                Navigator.pop(context);
                // TODO: integrate camera
              },
            ),
          ],
        ),
      ),
    );
  }
}
