import 'package:flutter/material.dart';
import 'package:assessment_app/features/shared/presentation/widgets/search_field.dart';
import 'package:assessment_app/features/home/presentation/constants/home_constants.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: HomeConstants.searchBarPadding,
      child: SearchField(
        prefixIcon: Icons.search_rounded,
        hintText: HomeConstants.searchHint,
      ),
    );
  }
}