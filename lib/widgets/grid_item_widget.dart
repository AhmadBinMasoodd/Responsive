import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:resposive/models/place.dart';
import 'package:resposive/pages/details_page.dart';

class GridItemWidget extends StatelessWidget {
  final Place place;
  const GridItemWidget({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    final fontSize=MediaQuery.of(context).size.width*0.025;
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => DetailsPage(place: place)),
          );
        },
        child: GridTile(
          footer: GridTileBar(
            backgroundColor: Colors.black45,
            title: AutoSizeText(place.title,maxFontSize: 28,minFontSize: 18, style: TextStyle(fontSize: fontSize)),
            subtitle: AutoSizeText(place.subtitle,minFontSize: 14,maxFontSize: 20, style: TextStyle(fontSize: fontSize)),
          ),
          child: Ink.image(image: AssetImage(place.image), fit: BoxFit.cover),
        ),
      ),
    );
  }
}
