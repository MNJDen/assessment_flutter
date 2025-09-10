import 'package:flutter/material.dart';
import 'package:assessment_app/features/shared/presentation/widgets/shimmer_card.dart';

class TabScreen2 extends StatelessWidget {
  const TabScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 8,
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
                    fontWeight: FontWeight.bold,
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
