import 'package:flutter/material.dart';
import 'package:islami_app/core/prefs_manger.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/core/routes_manger.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}


class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }
  void _navigate() async {
    bool didEnterBefore = await PrefsManger.didEnterBefore();
     Future.delayed(Duration(seconds: 2), (){
      if(didEnterBefore){
         Navigator.pushReplacementNamed(context, RoutesManger.mainLayout);
      } else {
        PrefsManger.saveEntring();
         Navigator.pushReplacementNamed(context, RoutesManger.onBoarding);
      }
    }); 
  }

  @override
  Widget build(BuildContext context) {
    //navigate(context);
    return Scaffold(
      backgroundColor: ColorsManger.balck,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 4),
            Image.asset(AssetsManger.splashLogo),
            Spacer(flex: 2),
            Image.asset(AssetsManger.branding),
          ],
        ),
      ),
    );
  }
}