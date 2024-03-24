import 'package:firstflutter/auth/auth_service.dart';
import 'package:firstflutter/auth/user_provider.dart';
import 'package:firstflutter/guessgender/user_gender_view.dart';
import 'package:firstflutter/home_screen/demo_page.dart';
import 'package:firstflutter/auth/home_screen.dart';
import 'package:firstflutter/home_screen/list_view.dart';
import 'package:firstflutter/home_screen/list_view_builder.dart';
import 'package:firstflutter/router.dart';
import 'package:firstflutter/shared_preferences/shares_preferences_example.dart';
import 'package:firstflutter/stakeboard/stake_view.dart';
import 'package:firstflutter/user_details/future_builder.dart';
import 'package:firstflutter/user_details/one_user_detail.dart';
import 'package:firstflutter/user_details/user_details_screen.dart';
import 'package:firstflutter/user_details/user_model.dart';
import 'package:firstflutter/user_details/user_service.dart';
import 'package:flutter/material.dart';
import 'package:firstflutter/auth/signup_screen.dart';
import 'package:provider/provider.dart';

import 'buttombar/buttombar.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => UserProvider()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AuthService authService = AuthService();
  @override
  void initState() {
    super.initState();
    authService.getUserData(context);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) => generateRoute(settings),
      //home: HomeScreen(),

      home: Provider.of<UserProvider>(context).user.token.isEmpty
          ? const HomeScreen()
          : const BottomBar(),
      //HomeScreen(),
      /*initialRoute: 'home_screen',
     routes: {
        'home_screen': (context) => const HomeScreen(),
        'signup_screen': (context) => const SignUp(),
        'demo_page': (context) => const Demo(),
        'list_view': (context) => const ListViewClass(),
        'list_view_builder': (context) => ListViewBuilder(),
      },*/
    );
  }
}

//class SignupScreen {}
