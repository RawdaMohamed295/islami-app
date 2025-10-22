import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/resources/assets_manger.dart';
import 'package:islami_app/core/resources/colors_manger.dart';
import 'package:islami_app/models/hadith_model.dart';

class HadithItem extends StatefulWidget {
  HadithItem({super.key, required this.index});
  int index;

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadithModel;
  @override
  void initState() {
    super.initState();
    loadHadithFile();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(AssetsManger.hadithCardBg)),
        borderRadius: BorderRadius.circular(18),
        color: ColorsManger.gold,
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    AssetsManger.suraDetailsPatternLeft,
                    color: ColorsManger.balck,
                  ),
                  Image.asset(
                    AssetsManger.suraDetailsPatternRight,
                    color: ColorsManger.balck,
                  ),
                ],
              ),
              hadithModel == null
                  ? Center(child: CircularProgressIndicator())
                  : Text(
                      hadithModel!.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
            ],
          ),
          hadithModel == null
              ? Center(child: CircularProgressIndicator())
              : Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      hadithModel!.content,
                      // overflow: TextOverflow.ellipsis,
                      // maxLines: 6,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        //  decorationStyle: TextDecorationStyle.dotted
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  loadHadithFile() {
    String filePhath = "assets/files/Hadith/h${widget.index}.txt";
    // String fileContent = await rootBundle.loadString(filePhath); /// async
    String fileContent = "";
    rootBundle.loadString(filePhath).then((result) {
      fileContent = result;
      List<String> hadithLines = fileContent.split("\n");
      String title = hadithLines[0];
      hadithLines.removeAt(0);
      String content = hadithLines.join();
      hadithModel = HadithModel(title: title, content: content);
      setState(() {});
    });
  }
}
