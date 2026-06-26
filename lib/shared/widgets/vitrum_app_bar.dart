import 'package:flutter/material.dart';
import 'package:viltrum/core/constants/app_colors.dart';

class VitrumAppBar extends StatelessWidget implements PreferredSizeWidget {
  const VitrumAppBar({super.key, this.title = 'Vitrum Core'});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      surfaceTintColor: AppColors.background,
      elevation: 0,
      centerTitle: false,
      titleSpacing: 0,
      leadingWidth: 48,
      leading: IconButton(
        tooltip: 'Menu',
        onPressed: () {},
        icon: const Icon(
          Icons.menu_rounded,
          color: AppColors.primaryRed,
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.primaryRed,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: 0,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: CircleAvatar(
            radius: 17,
            backgroundColor: AppColors.avatarBackground,
            child: IconButton(
              tooltip: 'Profile',
              padding: EdgeInsets.zero,
              onPressed: () {},
              icon: const Icon(
                Icons.person_outline_rounded,
                color: Colors.black,
                size: 19,
              ),
            ),
          ),
        ),
      ],
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: AppColors.appBarBorder),
      ),
    );
  }
}
