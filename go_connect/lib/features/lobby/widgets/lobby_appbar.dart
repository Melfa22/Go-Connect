import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';
import 'package:go_connect/core/constants/app_sizes.dart';
import 'package:go_connect/features/lobby/widgets/lobby_more_menu.dart';

class LobbyAppBar extends StatelessWidget {
  final String lobbyName;
  final String category;
  final VoidCallback onBack;
  final VoidCallback onMenuTap;

  const LobbyAppBar({
    super.key,
    required this.lobbyName,
    required this.category,
    required this.onBack,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.md,
      ),
      decoration: BoxDecoration(color: AppColors.surfaceDark
       
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Top controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: onBack,
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: AppSizes.iconMd,
                  ),
                ),

                _CategoryTag(category: category),

                IconButton(
  onPressed: () {
    final rootContext = context; // ✅ define it here
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
    builder: (_) => LobbyMoreSheet(rootContext: rootContext),
    );
  },
  icon: const Icon(
    Icons.more_vert_rounded,
    color: Colors.white,
    size: AppSizes.iconMd,
  ),
),

                
              ],
            ),

            const SizedBox(height: AppSizes.sm),

            // 🔹 Lobby name
            


           
          ],
        ),
      ),
    );
  }
}

class _CategoryTag extends StatelessWidget {
  final String category;

  const _CategoryTag({required this.category});

  @override 
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.md,
        vertical: AppSizes.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        border: Border.all(
          color: AppColors.limePrimary,
        ),
        // boxShadow: [
        //   BoxShadow(
        //     color: AppColors.limePrimary,
        //     blurRadius: 12,
        //   )
        // ],
      ),
      child: Text(
        category.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.limePrimary,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
      ),
    );
  }
}
