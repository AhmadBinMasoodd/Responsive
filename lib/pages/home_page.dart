import 'package:flutter/material.dart';
import 'package:resposive/widgets/drawer_widget.dart';
import 'package:resposive/widgets/place_gallery_widget.dart';
import 'package:resposive/widgets/responsive_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveWidget.isMobile(context);
    return Scaffold(
      appBar: AppBar(
          title: const Text('Tour App Responsive'),
          backgroundColor: Theme.of(context).primaryColor,
      ),
      drawer: isMobile ? const Drawer(child: DrawerWidget()) : null,
      body: ResponsiveWidget(
        mobile: buildMobile(),
        desktop: buildDesktop(),
        tablet: buildTablet(),
      ),
    );
  }
}

Widget buildMobile() {
  return Container(color: Colors.red, child: PlaceGalleryWidget());
}

Widget buildDesktop() {
  return Container(
    color: Colors.tealAccent,
    child: const Center(child: Text("Desktop Screen")),
  );
}

Widget buildTablet() {
  return Row(
    children: [
      Expanded(
        flex: 2,
        child: DrawerWidget(),
      ),
      Expanded(
        flex: 5,
        child: const PlaceGalleryWidget(),)
    ],
  );
}
