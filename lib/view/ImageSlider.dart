import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../Models/RealModel.dart';

class ImageSlider extends StatelessWidget {
  final Real real;

  ImageSlider({super.key, required this.real});

  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: Stack(
        children: [

          /// SLIDER
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: PageView.builder(
              controller: pageController,
              itemCount: real.images!.length,
              itemBuilder: (_, index) {
                return Image.network(
                  "https://clinicss.online/images/images/${real.images![index].name}",
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              },
            ),
          ),

          /// PRICE
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "${real.price ?? '0'} SAR",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          /// INDICATOR
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: pageController,
                count: real.images!.length,
                effect: const ExpandingDotsEffect(
                  dotHeight: 6,
                  dotWidth: 6,
                  activeDotColor: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
