import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/event_gallery/widgets/add_photo_fab.dart';
import 'package:go_connect/features/event_gallery/widgets/event_photogrid.dart';


class EventGalleryScreen extends StatelessWidget {
  const EventGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Event Gallery"),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(AppSizes.lg),
        child: EventPhotoGrid(),
      ),
      floatingActionButton: const AddPhotoFab(),
    );
  }
}
