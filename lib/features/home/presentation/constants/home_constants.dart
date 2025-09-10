import 'package:flutter/material.dart';

class HomeConstants {
  // Colors
  static const Color primaryColor = Colors.blue;
  static const Color backgroundColor = Colors.white;
  
  // App Title
  static const String appTitle = "Fun88";
  
  // Search
  static const String searchHint = "Search Games";
  
  // Tab Labels
  static const List<String> tabLabels = [
    "Category 1",
    "Category 2", 
    "Category 3",
    "Category 4",
    "Category 5"
  ];

  // Carousel
  static const int carouselItemCount = 3;
  static const double carouselHeight = 180.0;
  static const double carouselViewportFraction = 0.95;
  static const double carouselBorderRadius = 15.0;
  
  // Spacing & Padding
  static const EdgeInsets searchBarPadding = EdgeInsets.all(12);
  static const double drawerHeaderHeight = 140.0;
  static const double drawerBottomPadding = 20.0;
  
  // Text Styles
  static const TextStyle appBarTitleStyle = TextStyle(
    color: Colors.white,
  );
  
  static const TextStyle drawerTitleStyle = TextStyle(
    color: Colors.white,
    fontSize: 32,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle carouselTextStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  
  // Icon Theme
  static const IconThemeData appBarIconTheme = IconThemeData(
    color: Colors.white,
  );
}