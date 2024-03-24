import 'package:firstflutter/auth/home_screen.dart';
import 'package:firstflutter/buttombar/buttombar.dart';
import 'package:firstflutter/multiple_values.dart';
import 'package:firstflutter/notes/screen/add_note.dart';
import 'package:firstflutter/notes/screen/edit_note.dart';
import 'package:firstflutter/single_value.dart';
import 'package:flutter/material.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case HomeScreen.routeName:
      return MaterialPageRoute(
          settings: routeSettings, builder: (_) => const HomeScreen());
    case SingleValueScreen.routeName:
      var text = routeSettings.arguments as String;
      return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => SingleValueScreen(
                text: text,
              ));

    case MultipleValueScreen.routeName:
      final argument = routeSettings.arguments as Map<String, dynamic>;
      final childText = argument['childText'];
      final titleText = argument['titleText'];
      return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => MultipleValueScreen(
                bodytext: childText,
                text: titleText,
              ));
    case BottomBar.routeName:
      return MaterialPageRoute(
          settings: routeSettings, builder: (_) => const BottomBar());

    case AddNoteScreen.routeName:
      return MaterialPageRoute(
          settings: routeSettings, builder: (_) => const AddNoteScreen());
    case NoteEditScreen.routeName:
      final argument = routeSettings.arguments as Map<String, dynamic>;
      final noteDescription = argument["noteDescription"];
      final noteId = argument["noteId"];
      return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => NoteEditScreen(
                noteDescription: noteDescription,
                noteId: noteId,
              ));
    default:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const Scaffold(
          body: Center(
            child: Text("Screen Doesnot Exist"),
          ),
        ),
      );
  }
}
