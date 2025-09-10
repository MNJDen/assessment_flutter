import 'package:flutter/material.dart';
import 'package:assessment_app/features/home/presentation/constants/home_constants.dart';
import 'package:assessment_app/features/home/presentation/widgets/home_app_bar.dart';
import 'package:assessment_app/features/home/presentation/widgets/home_banner_carousel.dart';
import 'package:assessment_app/features/home/presentation/widgets/home_drawer.dart';
import 'package:assessment_app/features/home/presentation/widgets/home_search_bar.dart';
import 'package:assessment_app/features/tabs/presentation/widgets/tab_bar.dart';
import 'package:assessment_app/features/tabs/presentation/screens/tab_screen1.dart';
import 'package:assessment_app/features/tabs/presentation/screens/tab_screen2.dart';
import 'package:assessment_app/features/tabs/presentation/screens/tab_screen3.dart';
import 'package:assessment_app/features/tabs/presentation/screens/tab_screen4.dart';
import 'package:assessment_app/features/tabs/presentation/screens/tab_screen5.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTabIndex = 0;

  static const List<Widget> _tabViews = [
    TabScreen1(),
    TabScreen2(),
    TabScreen3(),
    TabScreen4(),
    TabScreen5(),
  ];

  void _onTabSelected(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeConstants.backgroundColor,
      resizeToAvoidBottomInset: false,
      appBar: const HomeAppBar(),
      drawer: HomeDrawer(
        onMenuItemTapped: _handleMenuItemTap,
        onLoginTapped: _handleLoginTap,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        const HomeSearchBar(),
        const HomeBannerCarousel(),
        _buildTabSection(),
        _buildTabContent(),
      ],
    );
  }

  Widget _buildTabSection() {
    return Tabs(
      tabs: HomeConstants.tabLabels,
      selectedIndex: _selectedTabIndex,
      onTabSelected: _onTabSelected,
    );
  }

  Widget _buildTabContent() {
    return Expanded(
      child: _tabViews[_selectedTabIndex],
    );
  }

  void _handleMenuItemTap(String menuItem) {
    Navigator.pop(context); // Close drawer
    
    switch (menuItem) {
      case 'Home':
        // Handle home navigation
        break;
      case 'About Us':
        // Handle about us navigation
        break;
      case 'FAQs':
        // Handle FAQs navigation
        break;
      case 'Settings':
        // Handle settings navigation
        break;
    }
  }

  void _handleLoginTap() {
    Navigator.pop(context); // Close drawer
    // Handle login logic
  }
}