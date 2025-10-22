import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  final List<String> tsabeh = ["سبحان اللّه", "الحمد للّه", "اللّه أكبر"];
  int index = 0;
  int counter = 0;
  double angle = 0;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsManger.sebhaBg),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AssetsManger.islamiLogo),
              Text(
                "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: ColorsManger.white,
                ),
              ),

              Expanded(
                child: Stack(
                  alignment: AlignmentGeometry.topCenter,
                  children: [
                    Image.asset(AssetsManger.sebhaHead, width: width * .45),
                    Positioned.fill(
                      top: MediaQuery.sizeOf(context).height * .065,
                      child: Stack(
                        alignment: AlignmentGeometry.center,
                        children: [
                          GestureDetector(
                            onTap: () => _onSebhaClick(),
                            child: Transform.rotate(
                              angle: angle,
                              child: Image.asset(AssetsManger.sebhaBody),
                            ),
                          ),
                          Column(
                            spacing: 8,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                tsabeh[index],
                                style: const TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: ColorsManger.white,
                                ),
                              ),
                              Text(
                                "$counter",
                                style: const TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: ColorsManger.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSebhaClick() {
    angle += 30;
    counter++;
    if (counter == 33) {
      counter = 0;
      index++;
      if (index == tsabeh.length) {
        index = 0;
      }
    }
    setState(() {});
  }
}
