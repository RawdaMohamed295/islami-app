import 'package:islami_app/core/resources/constant_manger.dart';
import 'package:islami_app/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManger {
  static Future<void> addSuraIndex(String suraIndex) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex = prefs.getStringList(
      CacheConstant.mostRecentKey) ?? [];
      if(mostRecentSurasIndex.contains(suraIndex)) {
        mostRecentSurasIndex.remove(suraIndex);
      }
    mostRecentSurasIndex.add(suraIndex);
    prefs.setStringList(CacheConstant.mostRecentKey, mostRecentSurasIndex);
  }


  static Future<List<SuraModel>>getMostRecentSuras() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<SuraModel> mostRececntSuras = [];
    List<String> mostRecentSurasIndex = prefs.getStringList(
      CacheConstant.mostRecentKey) ?? [];
    //["1", "2", "3"]
    for(int i = 0; i < mostRecentSurasIndex.length; i++){
      int index = int.parse(mostRecentSurasIndex[i]);
      mostRececntSuras.add(SuraModel.suras[index - 1]);
    }
    return mostRececntSuras.reversed.toList();
  }

 
 static Future<void> saveEntring() async {
   SharedPreferences prefs = await SharedPreferences.getInstance();
   prefs.setBool("isFirst", true);
 }


 static Future<bool> didEnterBefore() async {
   SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isFirst") ?? false;
 }
}