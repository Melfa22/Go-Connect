import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/auth/widgets/password_field.dart';
import 'package:go_connect/features/auth/widgets/primary_auth_button.dart';
import 'package:go_connect/features/home/view/home_screen.dart';

import '../widgets/auth_input_field.dart';
import '../widgets/profile_photo_picker.dart';

class SignupPage
    extends
        StatefulWidget {
  const SignupPage({
    super.key,
  });

  // Key? get _formKey => null;

  @override
  State<
    SignupPage
  >
  createState() => _SignupPageState();
}

class _SignupPageState
    extends
        State<
          SignupPage
        > {
  final _formKey =
      GlobalKey<
        FormState
      >();

  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _authCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool isEmail = true;
  String? selectedSex; // ✅ make nullable so we can check mandatory
  File? profileImage;

  final interests = [
    "AI",
    "Music",
    "Sports",
    "Coding",
    "Startups",
    "Movies",
    "Fitness",
    "Travel",
  ];
  final selectedInterests =
      <
        String
      >{};

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _locationCtrl.dispose();
    _authCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Create account",
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(
            AppSizes.lg,
          ),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 10,
                ),

                ProfilePhotoPicker(
                  image: profileImage,
                  onPick: () {
                    // later: image picker
                  },
                ),

                const SizedBox(
                  height: 28,
                ),

                _section(
                  "Basic info",
                ),

                AuthInputField(
                  hint: "Full name",
                  icon: Icons.person_outline,
                  controller: _nameCtrl,
                  validator:
                      (
                        v,
                      ) {
                        if (v ==
                                null ||
                            v.isEmpty) {
                          return "Enter your full name";
                        }
                        return null;
                      },
                ),
                _gap(),

                AuthInputField(
                  hint: "Age",
                  icon: Icons.cake_outlined,
                  controller: _ageCtrl,
                  keyboardType: TextInputType.number,
                  validator:
                      (
                        v,
                      ) {
                        if (v ==
                                null ||
                            v.isEmpty) {
                          return "Enter age";
                        }
                        final age = int.tryParse(
                          v,
                        );
                        if (age ==
                            null) {
                          return "Only numbers allowed";
                        }
                        if (age <
                            18) {
                          return "Must be 18+";
                        }
                        if (age >
                            88) {
                          return "Age must be less than 88";
                        }
                        return null;
                      },
                ),

                _gap(),

                AuthInputField(
                  hint: "Location",
                  icon: Icons.location_on_outlined,
                  controller: _locationCtrl,
                  validator:
                      (
                        v,
                      ) {
                        if (v ==
                                null ||
                            v.isEmpty) {
                          return "Enter your location";
                        }
                        return null;
                      },
                ),

                const SizedBox(
                  height: 22,
                ),

                _section(
                  "Gender",
                ),
                _genderSelector(),

                const SizedBox(
                  height: 22,
                ),

                _section(
                  "Interests",
                ),
                _interestSelector(),

                const SizedBox(
                  height: 28,
                ),

                _section(
                  "Authentication",
                ),

                PrimaryAuthField(
                  isEmail: isEmail,
                  controller: _authCtrl,
                  onToggle: () => setState(
                    () => isEmail = !isEmail,
                  ),
                ),

                _gap(),

                AuthPasswordField(
                  controller: _passwordCtrl,
                ),

                const SizedBox(
                  height: 28,
                ),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      final validForm = _formKey.currentState!.validate();
                      if (!validForm) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Please fix the errors",
                            ),
                          ),
                        );
                        return;
                      }
                      if (selectedSex ==
                          null) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Please select a gender",
                            ),
                          ),
                        );
                        return;
                      }
                      if (selectedInterests.isEmpty) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Please select at least one interest",
                            ),
                          ),
                        );
                        return;
                      }

                      // ✅ All checks passed → navigate
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   const SnackBar(content: Text("All fields valid! Navigating...")),
                      // );
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                _,
                              ) => HomeScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.limePrimary,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSizes.radiusMd,
                        ),
                      ),
                    ),
                    child: const Text(
                      "Create account",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 14,
                ),

                Center(
                  child: Text(
                    "By continuing, you agree to our Terms & Privacy Policy",
                    style:
                        Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(
                          color: Colors.white38,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ---------- widgets ----------

  Widget _section(
    String title,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 10,
      ),
      child: Text(
        title,
        style:
            Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }

  Widget _gap() => const SizedBox(
    height: 14,
  );

  Widget _genderSelector() {
    final items = [
      "Male",
      "Female",
      "Transgender",
    ];

    return Row(
      children: items.map(
        (
          e,
        ) {
          final selected =
              selectedSex ==
              e;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(
                () => selectedSex = e,
              ),
              child: Container(
                margin: const EdgeInsets.only(
                  right: 10,
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.limePrimary
                      : AppColors.surfaceDark,
                  borderRadius: BorderRadius.circular(
                    14,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  e,
                  style: TextStyle(
                    color: selected
                        ? Colors.black
                        : Colors.white70,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ).toList(),
    );
  }

  Widget _interestSelector() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: interests.map(
        (
          e,
        ) {
          final selected = selectedInterests.contains(
            e,
          );
          return ChoiceChip(
            label: Text(
              e,
            ),
            selected: selected,
            onSelected:
                (
                  _,
                ) {
                  setState(
                    () {
                      selected
                          ? selectedInterests.remove(
                              e,
                            )
                          : selectedInterests.add(
                              e,
                            );
                    },
                  );
                },
            selectedColor: AppColors.limePrimary,
            backgroundColor: AppColors.surfaceDark,
            labelStyle: TextStyle(
              color: selected
                  ? Colors.black
                  : Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          );
        },
      ).toList(),
    );
  }
}
