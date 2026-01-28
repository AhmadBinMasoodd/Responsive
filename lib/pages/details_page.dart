import 'package:flutter/material.dart';
import 'package:resposive/models/place.dart';
import 'package:resposive/widgets/place_details_widget.dart';

class DetailsPage extends StatelessWidget {
  final Place place;
  const DetailsPage({super.key,required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(place.subtitle),
        centerTitle: true,
      ),
      body: PlaceDetailsWidget(place:place),
    );
  }
}
