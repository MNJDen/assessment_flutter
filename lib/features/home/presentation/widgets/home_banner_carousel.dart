import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:assessment_app/features/home/presentation/constants/home_constants.dart';

class HomeBannerCarousel extends StatelessWidget {
  const HomeBannerCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: _buildCarouselOptions(),
      items: _buildCarouselItems(),
    );
  }

  CarouselOptions _buildCarouselOptions() {
    return CarouselOptions(
      height: HomeConstants.carouselHeight,
      autoPlay: true,
      enlargeCenterPage: true,
      viewportFraction: HomeConstants.carouselViewportFraction,
    );
  }

  List<Widget> _buildCarouselItems() {
    return List.generate(
      HomeConstants.carouselItemCount,
      (index) => _CarouselItem(index: index),
    );
  }
}

class _CarouselItem extends StatelessWidget {
  const _CarouselItem({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(HomeConstants.carouselBorderRadius),
            color: Colors.grey.shade300,
          ),
          child: Center(
            child: Text(
              "Carousel ${index + 1}",
              style: HomeConstants.carouselTextStyle,
            ),
          ),
        );
      },
    );
  }
}
