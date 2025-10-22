import 'package:flutter/material.dart';
import 'package:islami_app/config/theme/theme_manger.dart';
import 'package:islami_app/core/routes_manger.dart';

void main(){
  runApp(const IslamiApp());
  
}
class IslamiApp extends StatelessWidget{
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    theme: ThemeManger.light,
    darkTheme: ThemeManger.dark,
    themeMode: ThemeMode.light,
    debugShowCheckedModeBanner: false,
    routes: RoutesManger.routes,
    initialRoute: RoutesManger.splash,
  );
  }

}