import 'package:flutter/material.dart';
import 'package:assessment_app/features/shared/presentation/widgets/shimmer_card.dart';

class TabScreen1 extends StatefulWidget {
  const TabScreen1({super.key});

  @override
  State<TabScreen1> createState() => _TabScreen1State();
}

class _TabScreen1State extends State<TabScreen1> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 12,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 3 / 4,
        ),
        itemBuilder: (context, index) {
          return Stack(
            children: [
              const ShimmerBox(height: 180, radius: 10),
              Positioned(
                bottom: 8,
                left: 10,
                child: Text(
                  "Item ${index + 1}",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey.shade600,
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
