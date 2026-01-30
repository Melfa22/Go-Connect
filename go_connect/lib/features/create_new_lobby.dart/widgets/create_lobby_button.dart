import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'privacy_selector.dart';

class CreateLobbyButton extends StatelessWidget {
  final TextEditingController lobbyNameController;
  final TextEditingController descriptionController;

  final String? selectedCategory;
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;
  final String? selectedLocation;
  final LobbyPrivacy? privacy;

  final VoidCallback onCreate;

  const CreateLobbyButton({
    super.key,
    required this.lobbyNameController,
    required this.descriptionController,
    required this.selectedCategory,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedLocation,
    required this.privacy,
    required this.onCreate,
  });

  void _validateAndCreate(BuildContext context) {
    if (lobbyNameController.text.trim().isEmpty) {
      _showError(context, "Please enter lobby name");
      return;
    }

    if (descriptionController.text.trim().isEmpty) {
      _showError(context, "Please enter event description");
      return;
    }

    if (selectedCategory == null) {
      _showError(context, "Please select a category");
      return;
    }

    if (selectedDate == null || selectedTime == null) {
      _showError(context, "Please choose date & time");
      return;
    }

    if (selectedLocation == null || selectedLocation!.isEmpty) {
      _showError(context, "Please select event location");
      return;
    }

    if (privacy == null) {
      _showError(context, "Please choose lobby privacy");
      return;
    }

    FocusScope.of(context).unfocus();
    onCreate();
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
        child: SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            onPressed: () => _validateAndCreate(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(195, 183, 255, 58),
              foregroundColor: AppColors.backgroundDark,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusMd),
              ),
            ),
            child: const Text(
              "Create Lobby",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
                                                    