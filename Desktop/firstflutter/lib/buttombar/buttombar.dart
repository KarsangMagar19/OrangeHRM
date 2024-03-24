import 'package:firstflutter/auth/home_screen.dart';
import 'package:firstflutter/auth/signup_screen.dart';
import 'package:firstflutter/camera/camera_screen.dart';
import 'package:firstflutter/guessgender/user_gender_view.dart';
import 'package:firstflutter/location/location_screen.dart';
import 'package:firstflutter/notes/screen/add_note.dart';
import 'package:firstflutter/notes/screen/view_note.dart';
import 'package:firstflutter/stakeboard/stake_view.dart';
import 'package:firstflutter/tabbarview/tab_bar_view.dart';
import 'package:firstflutter/user_details/future_builder.dart';
import 'package:flutter/material.dart';

import '../weatherscreen/weather_screen.dart';

class BottomBar extends StatefulWidget {
  static const String routeName = "/bottom-bar";
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _page = 0;
  List<Widget> pages = [
    const WetherScreen(),
    const LocationScreen(),
    const ViewNoteScreen(),
    const AddNoteScreen(),
    const WetherScreen(),

    //const HomeScreen(),
    const FutureBuilderScreen(),
  ];
  void updatePage(int page) {
    setState(() {
      _page = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_page],
      bottomNavigationBar: NavigationBar(
        indicatorColor: Colors.amber,
        selectedIndex: _page,
        elevation: 10,
        onDestinationSelected: updatePage,
        destinations: const [
          NavigationDestination(
            label: 'Home',
            icon: Icon(Icons.home),
          ),
          NavigationDestination(
            label: '  favorite',
            icon: Icon(Icons.favorite),
          ),
          NavigationDestination(
            label: 'futureBuilder',
            icon: Icon(
              Icons.person,
            ),
          ),
        ],
      ),
    );
  }
}
