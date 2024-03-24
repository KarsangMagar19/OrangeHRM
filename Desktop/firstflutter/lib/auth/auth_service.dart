import 'dart:convert';

import 'package:firstflutter/auth/home_screen.dart';
import 'package:firstflutter/auth/signup_screen.dart';
import 'package:firstflutter/auth/user_provider.dart';
import 'package:firstflutter/buttombar/buttombar.dart';
import 'package:firstflutter/common/global_variable.dart';
import 'package:firstflutter/user_details/future_builder.dart';
import 'package:firstflutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  void signUpUser({
    required BuildContext context,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String address,
    required String contact,
  }) async {
    try {
      http.Response res = await http.post(
        Uri.parse("$baseUrl/api/signup"),
        body: jsonEncode({
          "firstName": firstName,
          "lastName": lastName,
          "email": email,
          "password": password,
          "address": address,
          "contact": contact
        }),
        headers: <String, String>{
          'content-Type': 'application/json;charset=UTF-8',
        },
      );
      if (res.statusCode == 200) {
        Navigator.pop(context);

        showSnackBar(context, "New Account Created");
      } else if (res.statusCode == 400) {
        Navigator.pop(context);
        showSnackBar(context, jsonDecode(res.body)['msg']);
      } else {
        Navigator.pop(context);
        showSnackBar(context, "Failed to Sign Up");
      }
    } catch (e) {
      showSnackBar(context, e.toString());
    }
  }

  //login
  void login({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    try {
      http.Response res = await http.post(
        Uri.parse("$baseUrl/api/signin"),
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
        headers: <String, String>{
          'content-Type': 'application/json;charset=UTF-8',
        },
      );
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if (res.statusCode == 200) {
        Navigator.pop(context);
        Provider.of<UserProvider>(context, listen: false).setUser(res.body);
        await prefs.setString('x-auth-token', jsonDecode(res.body)['token']);
        Navigator.pushNamedAndRemoveUntil(
          context,
          BottomBar.routeName,
          (route) => false,
        );

        showSnackBar(context, "Logged in Successfully");
      } else if (res.statusCode == 400) {
        Navigator.pop(context);
        showSnackBar(context, jsonDecode(res.body)['msg']);
      } else {
        Navigator.pop(context);
        showSnackBar(context, "Failed to Login");
      }
    } catch (e) {
      showSnackBar(context, e.toString());
    }
  }

  //get user data
  void getUserData(BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('x-auth-token');

      if (token == null) {
        prefs.setString('x-auth-token', '');
        return;
      }

      var tokenRes = await http
          .post(Uri.parse('$baseUrl/tokenIsValid'), headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      });

      var response = jsonDecode(tokenRes.body);

      if (response == true) {
        //get the user data
        http.Response userRes = await http.get(Uri.parse('$baseUrl/'),
            headers: <String, String>{
              'Content-Type': 'application/json; charset=UTF-8',
              'x-auth-token': token
            });

        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.setUser(userRes.body);
      }
    } catch (e) {
      print("Program failed on catch");
      showSnackBar(context, e.toString());
    }
  }

  //method for logout user
  void logOut(BuildContext context) async {
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      await sharedPreferences.setString('x-auth-token', "");
      //will not go back if back button pressed
      Navigator.pushNamedAndRemoveUntil(
          context, HomeScreen.routeName, (route) => false);
    } catch (e) {
      showSnackBar(context, e.toString());
    }
  }
}
