import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/features/main_layout/tabs/hadith/widgets/hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(AssetsManger.hadithTabBg),
        ),
      ),
      child: Column(
        children: [
          Expanded(child: Image.asset(AssetsManger.islamiLogo)),
          Expanded(
            flex: 4,
            child: CarouselSlider(
              options: CarouselOptions(
                height: 400.0,
                //viewportFraction: 0.8,
                autoPlay: false,
                enlargeCenterPage: true,
                //enlargeFactor: 0.5
              ),
              items: List.generate(
                50,
                (index) => HadithItem(index: index + 1),
              ).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
