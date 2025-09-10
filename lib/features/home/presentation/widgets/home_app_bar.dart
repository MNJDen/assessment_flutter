import 'package:flutter/material.dart';
import 'package:assessment_app/features/home/presentation/constants/home_constants.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: HomeConstants.primaryColor,
      elevation: 1,
      title: const Text(
        HomeConstants.appTitle,
        style: HomeConstants.appBarTitleStyle,
      ),
      iconTheme: HomeConstants.appBarIconTheme,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}