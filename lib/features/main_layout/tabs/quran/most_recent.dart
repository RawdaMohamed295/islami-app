import 'package:flutter/material.dart';
import 'package:islami_app/core/prefs_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/features/main_layout/tabs/quran/most_recent_item.dart';
import 'package:islami_app/models/sura_model.dart';

class MostRecent extends StatefulWidget {
  const MostRecent({super.key});

  @override
  State<MostRecent> createState() => MostRecentState();
}

class MostRecentState extends State<MostRecent> {
  List<SuraModel> mostRececntSuras = [];
  fetchMostRecentSuras() async{
    mostRececntSuras = await PrefsManger.getMostRecentSuras();
    setState(() {
    });
  }
  @override
  void initState() {
    super.initState();
    fetchMostRecentSuras();
  }
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: mostRececntSuras.isEmpty ? false : true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(
            "Most Recently",
             style: TextStyle(
              color: ColorsManger.ofwhite, 
              fontSize: 16, fontWeight: 
              FontWeight.bold),),
              SizedBox(height: 10),
           SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.18,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (context, index) => SizedBox(width: 4),
                        itemBuilder: (context, index) => MostRecentItem(sura: mostRececntSuras[index]),
                        itemCount: mostRececntSuras.length,
                      ),
                    ),
        ],
      ),
    );
  }
}