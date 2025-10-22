import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/colors_manger.dart';

class ThemeManger {
  static final ThemeData light = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManger.balck,
      foregroundColor: ColorsManger.gold,
      centerTitle: true,
      titleTextStyle: TextStyle(color: ColorsManger.gold, fontSize: 18, fontWeight: FontWeight.bold),
    ) ,
    scaffoldBackgroundColor: ColorsManger.balck,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ColorsManger.gold,
        //type: BottomNavigationBarType.fixed,
        selectedItemColor: ColorsManger.white,
        unselectedItemColor: ColorsManger.balck,
        // selectedIconTheme: IconThemeData(size: 60),
    ),
        inputDecorationTheme: InputDecorationTheme(
          prefixIconColor: ColorsManger.gold,
          labelStyle: TextStyle(
            color: ColorsManger.ofwhite,
            fontSize: 14,
          ),
       enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: ColorsManger.gold, width: 1)
                ),
                 focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: ColorsManger.gold, width: 1)
                )
    )
  );

  static final ThemeData dark = ThemeData(
    scaffoldBackgroundColor: ColorsManger.balck,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ColorsManger.gold,
       // type: BottomNavigationBarType.fixed,
        selectedItemColor: ColorsManger.white,
        unselectedItemColor: ColorsManger.balck,
       // selectedIconTheme: IconThemeData(size: 60),
    ),
    inputDecorationTheme: InputDecorationTheme(
       enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: ColorsManger.gold, width: 1)
                ),
                 focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: ColorsManger.gold, width: 1)
                )
    )
  );

}