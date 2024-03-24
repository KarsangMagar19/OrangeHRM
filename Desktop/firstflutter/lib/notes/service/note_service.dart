import 'dart:convert';

import 'package:firstflutter/auth/user_model.dart';
import 'package:firstflutter/auth/user_provider.dart';
import 'package:firstflutter/common/global_variable.dart';
import 'package:firstflutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class NoteService {
  void addNote({
    required BuildContext context,
    required String noteDescription,
  }) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    try {
      http.Response res = await http.post(
        Uri.parse('$baseUrl/api/add-note'),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': userProvider.user.token,
        },
        body: jsonEncode({
          "noteDescription": noteDescription,
        }),
      );

      if (res.statusCode == 200) {
        User user =
            userProvider.user.copyWith(notes: jsonDecode(res.body)['notes']);
        userProvider.setUserFromModel(user);
        Navigator.pop(context);
      } else {
        throw "cannot add note ${res.statusCode}";
      }
    } catch (e) {
      showSnackBar(context, e.toString());
    }
  }

  //update note
  void updateNote({
    required BuildContext context,
    required String noteDescription,
    required String noteId,
  }) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    try {
      http.Response res = await http.put(
        Uri.parse('$baseUrl/api/edit-note'),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': userProvider.user.token,
        },
        body:
            jsonEncode({"noteDescription": noteDescription, "noteId": noteId}),
      );

      if (res.statusCode == 200) {
        User user =
            userProvider.user.copyWith(notes: jsonDecode(res.body)['notes']);
        userProvider.setUserFromModel(user);
        Navigator.pop(context);
      } else {
        throw "cannot add note ${res.statusCode}";
      }
    } catch (e) {
      // ignore: use_build_context_synchronously
      showSnackBar(context, e.toString());
    }
  }

  //delete note
  void deleteNote({
    required BuildContext context,
    required String noteId,
  }) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    try {
      http.Response res = await http.delete(
        Uri.parse('$baseUrl/api/delete-note'),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': userProvider.user.token,
        },
        body: jsonEncode({
          "noteId": noteId,
        }),
      );

      if (res.statusCode == 200) {
        User user =
            userProvider.user.copyWith(notes: jsonDecode(res.body)['notes']);
        userProvider.setUserFromModel(user);
      } else {
        throw "cannot add note ${res.statusCode}";
      }
    } catch (e) {
      // ignore: use_build_context_synchronously
      showSnackBar(context, e.toString());
    }
  }
}
