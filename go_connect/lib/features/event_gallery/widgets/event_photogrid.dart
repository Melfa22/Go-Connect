import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_sizes.dart';

import 'package:go_connect/features/event_gallery/widgets/photo_view_screen.dart';

class EventPhotoGrid extends StatelessWidget {
  const EventPhotoGrid({super.key});

  static final List<String> demoImages = [
    "https://picsum.photos/id/1011/500/500",
    "https://picsum.photos/id/1015/500/500",
    "https://picsum.photos/id/1025/500/500",
    "https://picsum.photos/id/1035/500/500",
    "https://picsum.photos/id/1041/500/500",
    "https://picsum.photos/id/1060/500/500",
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: demoImages.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppSizes.sm,
        mainAxisSpacing: AppSizes.sm,
      ),
      itemBuilder: (context, index) {
        final imageUrl = demoImages[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PhotoViewScreen(
                  images: demoImages,
                  initialIndex: index,
                ),
              ),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
            child: Hero(
              tag: imageUrl,
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),
        );
      },
    );
  }
}
