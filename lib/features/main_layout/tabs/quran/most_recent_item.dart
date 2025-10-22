import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/models/sura_model.dart';

class MostRecentItem extends StatelessWidget {
  const MostRecentItem({super.key, required this.sura});
 final SuraModel sura;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(7), 
      decoration: BoxDecoration(
        color: ColorsManger.gold,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(sura.suraNameEn, style: TextStyle(fontSize: 24, color: ColorsManger.balck, fontWeight: FontWeight.bold)),
              Text(sura.suraNameAr, style: TextStyle(fontSize: 24, color: ColorsManger.balck, fontWeight: FontWeight.bold)),
              Text("${sura.versesNum} Verses", style: TextStyle(fontSize: 14, color: ColorsManger.balck, fontWeight: FontWeight.bold)),
            ],
          ),
          Image.asset(AssetsManger.mostRecentCardImage)
      ],),
    );
  }
}