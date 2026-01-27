import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/create_new_lobby.dart/widgets/category_selector.dart';
import 'package:go_connect/features/create_new_lobby.dart/widgets/create_lobby_button.dart';
import 'package:go_connect/features/create_new_lobby.dart/widgets/event_datetime_location_row.dart';
import 'package:go_connect/features/create_new_lobby.dart/widgets/event_description_input.dart';
import 'package:go_connect/features/create_new_lobby.dart/widgets/lobby_name_input.dart';
import 'package:go_connect/features/create_new_lobby.dart/widgets/new_lobby_header.dart';
import 'package:go_connect/features/create_new_lobby.dart/widgets/privacy_selector.dart';

class NewLobby extends StatefulWidget {
  const NewLobby({super.key});

  @override
  State<NewLobby> createState() => _NewLobbyState();
}

class _NewLobbyState extends State<NewLobby> {
  final TextEditingController _lobbyNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String location = "";

  String? selectedCategory;
  LobbyPrivacy? privacy;

  final List<String> categories = [
    "Cycling",
    "Trekking",
    "Fitness",
    "Study",
    "Travel",
    "Music",
  ];

  @override
  void dispose() {
    _lobbyNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.lg),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CreateLobbyHeader(
                  onBack: () => Navigator.pop(context),
                ),

                const SizedBox(height: AppSizes.xl),

                LobbyNameInput(controller: _lobbyNameController),

                const SizedBox(height: AppSizes.lg),

                EventDescriptionInput(controller: _descriptionController),

                const SizedBox(height: AppSizes.lg),

                CategorySelector(
                  categories: categories,
                  selectedCategory: selectedCategory,
                  onSelected: (value) {
                    setState(() {
                      selectedCategory = value;
                    });
                  },
                ),

                const SizedBox(height: AppSizes.xl),

                EventDateTimeLocationRow(
                  selectedDate: selectedDate,
                  selectedTime: selectedTime,
                  location: location,
                  onPickDate: () async {
                    final picked = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                      initialDate: DateTime.now(),
                    );
                    if (picked != null) {
                      setState(() => selectedDate = picked);
                    }
                  },
                  onPickTime: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (picked != null) {
                      setState(() => selectedTime = picked);
                    }
                  },
                  onPickLocation: () async {
                    final result = await showDialog<String>(
                      context: context,
                      builder: (_) {
                        String temp = location;
                        return AlertDialog(
                          backgroundColor: AppColors.surfaceDark,
                          title: const Text("Enter location"),
                          content: TextField(
                            autofocus: true,
                            style: const TextStyle(color: Colors.white),
                            onChanged: (v) => temp = v,
                            decoration: const InputDecoration(
                              hintText: "e.g. Marina Beach",
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, temp),
                              child: const Text("Save"),
                            ),
                          ],
                        );
                      },
                    );

                    if (result != null && result.isNotEmpty) {
                      setState(() => location = result);
                    }
                  },
                ),

                const SizedBox(height: AppSizes.xl),

                PrivacySelector(
                  selected: privacy,
                  onChanged: (value) {
                    setState(() => privacy = value);
                  },
                ),

                const SizedBox(height: AppSizes.xxl),

                CreateLobbyButton(
                  lobbyNameController: _lobbyNameController,
                  descriptionController: _descriptionController,
                  selectedCategory: selectedCategory,
                  selectedDate: selectedDate,
                  selectedTime: selectedTime,
                  selectedLocation: location,
                  privacy: privacy,
                  onCreate: () {
                    print("Lobby Created");
                  },
                ),

                const SizedBox(height: AppSizes.xxl),
              ],
            ),
          ),
        ),
      ),
    ); 
  }
}
