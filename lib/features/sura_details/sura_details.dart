import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/features/main_layout/tabs/quran/quran_item.dart';
import 'package:islami_app/features/sura_details/verse_item.dart';

class SuraDetails extends StatefulWidget {
  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  //late SuraModel arguments;
  late SuraDetailsArguments arguments;
  //String suraContent = "";

  List<String> verses = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    arguments.mostRecentKey.currentState!.fetchMostRecentSuras();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    arguments =
        ModalRoute.of(context)?.settings.arguments as SuraDetailsArguments;
    loadSuraContent(arguments.suraModel.suraIndex);

    /// bloking 10 secs
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(arguments.suraModel.suraNameEn)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(AssetsManger.suraDetailsPatternLeft),
                    Image.asset(AssetsManger.suraDetailsPatternRight),
                  ],
                ),
                Text(
                  arguments.suraModel.suraNameAr,
                  style: TextStyle(
                    color: ColorsManger.gold,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            Expanded(
              child: verses.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(
                        color: ColorsManger.gold,
                      ),
                    )
                  : ListView.builder(
                      itemBuilder: (context, index) =>
                          VerseItem(verse: verses[index]),
                      itemCount: verses.length,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void loadSuraContent(String suraIndex) async {
    String filePath = "assets/files/Suras/$suraIndex.txt";
    String fileContent = await rootBundle.loadString(filePath);
    //print(fileContent);
    // suraContent = fileContent;
    // setState(() { });
    List<String> suraLines = fileContent.trim().split("\n");
    //suraLines.forEach((line){print(line);});
    for (int i = 0; i < suraLines.length; i++) {
      suraLines[i] += "[${i + 1}]";
    }
    await Future.delayed(Duration(seconds: 1));

    /// to avoid race condition

    // suraContent = suraLines.join();
    for (String sura in suraLines) {
      log(sura);
    }
    setState(() {
      verses = suraLines;
    });
  }

  // void test(){
  //   String name = stdin.readLineSync()!; /// bloking
  //   print("Hello");
  // }
}
