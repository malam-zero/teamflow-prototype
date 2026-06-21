import 'package:flutter/material.dart';
import 'package:teamflow/core/theme/app_theme.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      title: const Text(
        'Dashboard',
        style: TextStyle(
          color: AppColors.textPrimary, // Use theme primary text color
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: AppColors.textPrimary, // Use theme primary text color
          ),
          onPressed: () {},
        ),
        const Padding(
          padding: EdgeInsets.only(right: 16.0),
          child: CircleAvatar(
            backgroundColor:
                Color(0xFF0C2869), // Use card background for the avatar
            child: Icon(
              Icons.person_outline,
              color: AppColors.textPrimary, // Use theme primary text color
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
