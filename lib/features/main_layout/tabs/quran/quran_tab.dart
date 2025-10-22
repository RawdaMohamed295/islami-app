import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/features/main_layout/tabs/quran/most_recent.dart';
import 'package:islami_app/features/main_layout/tabs/quran/quran_item.dart';
import 'package:islami_app/models/sura_model.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredList = SuraModel.suras;
  GlobalKey<MostRecentState> mostRacentKey = GlobalKey<MostRecentState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(AssetsManger.quranTabBackground),
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ColorsManger.balck,
              ColorsManger.balck.withValues(alpha: 0.6),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(AssetsManger.islamiLogo),
            TextField(
              cursorColor: ColorsManger.gold,
              onChanged: (searchKey) => {fiterSurasList(searchKey)},
              style: TextStyle(color: ColorsManger.ofwhite, fontSize: 14),
              decoration: InputDecoration(
                prefixIcon: ImageIcon(AssetImage(IconAssets.quran)),
                labelText: "Sura name",
              ),
            ),
            SizedBox(height: 20),
            MostRecent(key: mostRacentKey),
            SizedBox(height: 10),
            Text(
              "Suras List",
              style: TextStyle(
                color: ColorsManger.ofwhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                //physics: NeverScrollableScrollPhysics(),
                //shrinkWrap: true,
                separatorBuilder: (context, index) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  color: ColorsManger.white,
                  width: double.infinity,
                  height: 1,
                ),
                itemBuilder: (context, index) => QuranItem(
                  suraModel: filteredList[index],
                  mostRacentKey: mostRacentKey,
                ),
                itemCount: filteredList.length,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void fiterSurasList(String searchKey) {
    filteredList = SuraModel.suras
        .where(
          (sura) =>
              sura.suraNameEn.toLowerCase().contains(searchKey.toLowerCase()) ||
              sura.suraNameAr.contains(searchKey),
        )
        .toList();
    setState(() {});
  }
}
