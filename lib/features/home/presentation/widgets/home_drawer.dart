import 'package:flutter/material.dart';
import 'package:assessment_app/features/home/presentation/constants/home_constants.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({
    super.key,
    required this.onMenuItemTapped,
    required this.onLoginTapped,
  });

  final Function(String) onMenuItemTapped;
  final VoidCallback onLoginTapped;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: HomeConstants.backgroundColor,
      child: Column(
        children: [
          _buildDrawerHeader(),
          _buildMenuItems(),
          _buildBottomSection(),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return SizedBox(
      height: HomeConstants.drawerHeaderHeight,
      child: Stack(
        children: [
          _buildHeaderBackground(),
          _buildHeaderDecorations(),
          _buildHeaderContent(),
        ],
      ),
    );
  }

  Widget _buildHeaderBackground() {
    return Container(color: HomeConstants.primaryColor);
  }

  Widget _buildHeaderDecorations() {
    return Stack(
      children: [
        _buildCircleDecoration(
          top: -50,
          left: -60,
          size: 200,
        ),
        _buildCircleDecoration(
          top: -50,
          right: -30,
          size: 140,
        ),
      ],
    );
  }

  Widget _buildCircleDecoration({
    double? top,
    double? left,
    double? right,
    required double size,
  }) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.2),
        ),
      ),
    );
  }

  Widget _buildHeaderContent() {
    return Theme(
      data: ThemeData().copyWith(
        dividerTheme: const DividerThemeData(
          thickness: 0,
          color: Colors.transparent,
        ),
      ),
      child: const DrawerHeader(
        child: Row(
          children: [
            Text(
              HomeConstants.appTitle,
              style: HomeConstants.drawerTitleStyle,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItems() {
    return Expanded(
      child: ListView(
        padding: EdgeInsets.zero,
        children: _MenuItems.items
            .map((item) => _buildMenuItem(item))
            .toList(),
      ),
    );
  }

  Widget _buildMenuItem(_MenuItem item) {
    return ListTile(
      leading: Icon(item.icon),
      title: Text(item.title),
      onTap: () => onMenuItemTapped(item.title),
    );
  }

  Widget _buildBottomSection() {
    return Column(
      children: [
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.only(bottom: HomeConstants.drawerBottomPadding),
          child: ListTile(
            leading: const Icon(Icons.login),
            title: const Text("Log in"),
            onTap: onLoginTapped,
          ),
        ),
      ],
    );
  }
}

// Helper class for menu items
class _MenuItem {
  const _MenuItem({
    required this.icon,
    required this.title,
  });

  final IconData icon;
  final String title;
}

class _MenuItems {
  static const List<_MenuItem> items = [
    _MenuItem(icon: Icons.home_outlined, title: "Home"),
    _MenuItem(icon: Icons.people_alt_outlined, title: "About Us"),
    _MenuItem(icon: Icons.question_answer_outlined, title: "FAQs"),
    _MenuItem(icon: Icons.settings_outlined, title: "Settings"),
  ];
}