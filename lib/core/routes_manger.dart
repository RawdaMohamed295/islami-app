import 'package:flutter/widgets.dart';
import 'package:islami_app/features/main_layout/main_layout.dart';
import 'package:islami_app/features/onboarding/onboarding.dart' show Onboarding;
import 'package:islami_app/features/splash/splash.dart';
import 'package:islami_app/features/sura_details/sura_details.dart';

class RoutesManger {
  static const String splash = "/splash";
  static const String onBoarding = "/onBoarding";
  static const String mainLayout = "/mainlayout";
  static const String suraDetails = "/suraDetails";
  static Map<String, WidgetBuilder> routes = {
    splash : (_)=> SplashScreen(),
    onBoarding : (_)=> Onboarding(),
    mainLayout : (_)=> MainLayout(),
    suraDetails : (_)=> SuraDetails(),
  };
}