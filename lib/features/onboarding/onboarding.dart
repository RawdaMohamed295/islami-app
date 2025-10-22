import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/features/main_layout/main_layout.dart';

class Onboarding extends StatelessWidget {
   Onboarding({super.key});

    final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => MainLayout()),
    );
  }

  Widget _buildImage(String assetName, [double width = 350]) {
    return Image.asset('assets/images/$assetName', width: width);
  }

  @override
  Widget build(BuildContext context) {
      const bodyStyle =  TextStyle(
        fontSize: 24.0, 
        fontWeight: FontWeight.bold, 
        color: ColorsManger.gold);

    const pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 22.0, 
        fontWeight: FontWeight.bold, 
        color: ColorsManger.gold),
      bodyTextStyle: bodyStyle,
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: ColorsManger.balck,
      imagePadding: EdgeInsets.zero,
    );
    
    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: ColorsManger.balck,
      allowImplicitScrolling: true,
      autoScrollDuration: 3000,
      infiniteAutoScroll: true,
      // globalHeader: Align(
      //   alignment: Alignment.topRight,
      //   child: SafeArea(
      //     child: Padding(
      //       padding: const EdgeInsets.only(top: 16, right: 16),
      //       child: Image.asset(AssetsManger.islamiLogo),
      //     ),
      //   ),
      // ),
      // globalFooter: SizedBox(
      //   width: double.infinity,
      //   height: 60,
      //   child: ElevatedButton(
      //     child: const Text(
      //       'Let\'s go right away!',
      //       style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
      //     ),
      //     onPressed: () => _onIntroEnd(context),
      //   ),
      // ),
      pages: [
        PageViewModel(
          title: "Welcome To Islami App",
          body:"",
          image: Image.asset(AssetsManger.onBoarding1),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Welcome To Islami",
          body:
              "We Are Very Excited To Have You In Our Community",
          image: Image.asset(AssetsManger.onBoarding2),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Reading the Quran",
          body:
              "Read, and your Lord is the Most Generous",
          image: Image.asset(AssetsManger.onBoarding3),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Bearish",
          body:
              "Praise the name of your Lord, the Most High",
          image: Image.asset(AssetsManger.onBoarding4),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Holy Quran Radio",
          body:
              "You can listen to the Holy Quran Radio through the application for free and easily",
          image: Image.asset(AssetsManger.onBoarding5),
          decoration: pageDecoration,
        ),

      ],
      onDone: () => _onIntroEnd(context),
     // onSkip: () => _onIntroEnd(context), // You can override onSkip callback
     // showSkipButton: true,
    //skip: const Text('Skip', style: TextStyle(fontWeight: FontWeight.w600)),

      skipOrBackFlex: 0,
      nextFlex: 0,
      
      //rtl: true, // Display as right-to-left
      showBackButton: true,
      back: Text(
        "Back",
         style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: ColorsManger.gold,
         ),),
     
      showNextButton: true,
      next: Text(
        "Next",
         style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: ColorsManger.gold,
         ),),
     showDoneButton: true,
      done: Text(
        "Finish",
         style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: ColorsManger.gold,
         ),),
     
      controlsMargin: const EdgeInsets.all(16),

      dotsDecorator: const DotsDecorator(
        size: Size(10.0, 10.0),
        color: Color(0xFFBDBDBD),
        activeColor: ColorsManger.gold,
        activeSize: Size(22.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      // dotsContainerDecorator: const ShapeDecoration(
      //   color: Colors.black87,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.all(Radius.circular(8.0)),
      //   ),
      // ),
    );
  }
}