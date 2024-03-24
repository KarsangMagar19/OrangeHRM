import 'dart:convert';

import 'package:firstflutter/guessgender/user_gender_model.dart';
import 'package:firstflutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GenderService {
  Future<GenderModel?> checkIdentityTry({
    required String predictionName,
    required BuildContext context,
  }) async {
    GenderModel? genderModel;
    try {
      http.Response res = await http
          .get(Uri.parse('https://api.genderize.io/?name=$predictionName'));
      // if

      // print("the status code is ${res.statusCode}");
      // print("the res code is ${res.body}");
      if (jsonDecode(res.body)['gender'] != null) {
        return genderModel = genderModelFromJson(res.body);
      } else {
        showSnackBar(context, jsonDecode(res.body)['error']);
        return genderModel;
      }
    } catch (e) {
      print(e.toString());
      showSnackBar(context, e.toString());
      return genderModel;
    }
  }
}
