import 'package:flutter/material.dart';
import 'package:islami_app/core/prefs_manger.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/core/routes_manger.dart';
import 'package:islami_app/features/main_layout/tabs/quran/most_recent.dart';
import 'package:islami_app/models/sura_model.dart';

class QuranItem extends StatelessWidget {
  const QuranItem({super.key, required this.suraModel, required this.mostRacentKey});
    final SuraModel suraModel;
    final GlobalKey<MostRecentState> mostRacentKey;


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        PrefsManger.addSuraIndex(suraModel.suraIndex);
        Navigator.pushNamed(context, RoutesManger.suraDetails, arguments: SuraDetailsArguments(suraModel: suraModel, mostRecentKey: mostRacentKey));
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(AssetsManger.suraNumBg),
                Text(
                  suraModel.suraIndex,
                 style: TextStyle(color: ColorsManger.white, fontSize: 14, fontWeight: FontWeight.bold),)
              ],
            ),
            SizedBox(width: 18),
            Column(
              children: [
                Text(
                  suraModel.suraNameEn, 
                style: TextStyle(color: ColorsManger.white, fontSize: 20, fontWeight: FontWeight.bold),),
                Text(
                  suraModel.versesNum, 
                style: TextStyle(color: ColorsManger.white, fontSize: 14, fontWeight: FontWeight.bold),)
              ],
            ),
            Spacer(),
            Text(
              suraModel.suraNameAr, 
            style: TextStyle(color: ColorsManger.white, fontSize: 20, fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }

}

class SuraDetailsArguments{
  SuraModel suraModel;
  GlobalKey<MostRecentState> mostRecentKey;

  SuraDetailsArguments({required this.suraModel, required this.mostRecentKey});

}