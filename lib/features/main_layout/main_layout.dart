import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/features/main_layout/tabs/hadith/hadith_tab.dart';
import 'package:islami_app/features/main_layout/tabs/quran/quran_tab.dart';
import 'package:islami_app/features/main_layout/tabs/radio/radio_tab.dart';
import 'package:islami_app/features/main_layout/tabs/sebha/sebha_tab.dart';
import 'package:islami_app/features/main_layout/tabs/time/time_tab.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;
  List<Widget> tabs = [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[selectedIndex],
      bottomNavigationBar: _bulidButtomNavBar(),
    );
  }

  Widget _bulidButtomNavBar() {
    return  BottomNavigationBar(
        onTap: _onTab,
        currentIndex: selectedIndex,
        items: [
          BottomNavigationBarItem(icon: _buildIcon(icon: IconAssets.quran, isSelected: selectedIndex == 0),
           label:"Quran", backgroundColor: ColorsManger.gold),
          BottomNavigationBarItem(icon: _buildIcon(icon: IconAssets.hadith, isSelected: selectedIndex == 1),
           label:"Hadith", backgroundColor: ColorsManger.gold),
          BottomNavigationBarItem(icon: _buildIcon(icon: IconAssets.sebha, isSelected: selectedIndex == 2),
           label:"Sebha", backgroundColor: ColorsManger.gold),
          BottomNavigationBarItem(icon: _buildIcon(icon: IconAssets.radio, isSelected: selectedIndex == 3),
           label:"Radio", backgroundColor: ColorsManger.gold),
          BottomNavigationBarItem(icon: _buildIcon(icon: IconAssets.time, isSelected: selectedIndex == 4),
           label:"Time", backgroundColor: ColorsManger.gold),
        ],);
  
  }

  Widget _buildIcon({required String icon, required bool isSelected}){
    return isSelected? Container(
      padding:EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(60),
        color: ColorsManger.balck.withValues(alpha: .7),
      ),
      child: ImageIcon(AssetImage(icon))): ImageIcon(AssetImage(icon));
  }
  
  void _onTab(int newIndex){
          selectedIndex = newIndex;
          setState(() {
          });
        }
}