import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:resposive/models/place.dart';

class PlaceDetailsWidget extends StatelessWidget {
  final Place place;
  const PlaceDetailsWidget({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;
    final fontSize=MediaQuery.of(context).size.width*0.025;
    return ListView(
      children: [
        Image.asset(
          place.image,
          height: 320,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        buildTitle(fontSize),
        buildButtons(color),
        buildDescription(fontSize),
      ],
    );
  }

  Widget buildDescription(double fontSize) {
    return Padding(
      padding: EdgeInsets.all(24),
      child: AutoSizeText(place.description,
          maxFontSize: 24,
          minFontSize: 12,
          style: TextStyle(fontSize: fontSize)),
    );
  }

  Widget buildTitle(double fontSize) {
    return Container(
      padding: EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(place.title,
                    minFontSize: 16,
                    maxFontSize: 32,
                    style: TextStyle(fontSize: fontSize,fontWeight: FontWeight.bold)),
                const SizedBox(height: 8.0),
                AutoSizeText(
                  place.subtitle,
                  minFontSize: 12,
                  maxFontSize: 22,
                  style: TextStyle(color: Colors.grey[200], fontSize: fontSize),
                ),
              ],
            ),
          ),
          Icon(Icons.star, color: Colors.red[500]),
          const SizedBox(width: 8),
          const Text('41'),
        ],
      ),
    );
  }

  Widget buildButtons(Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        buildButton(color, Icons.call, 'Call'),
        buildButton(color, Icons.near_me, 'Route'),
        buildButton(color, Icons.share, 'Share'),
      ],
    );
  }

  Widget buildButton(Color color, IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(fontSize: 12, color: color)),
        ],
      ),
    );
  }
}
