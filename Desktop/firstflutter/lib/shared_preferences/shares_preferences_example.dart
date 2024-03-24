import 'package:firstflutter/common/common_button.dart';
import 'package:firstflutter/common/common_textfield.dart';
import 'package:firstflutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesExample extends StatefulWidget {
  const SharedPreferencesExample({super.key});

  @override
  State<SharedPreferencesExample> createState() =>
      _SharedPreferencesExampleState();
}

class _SharedPreferencesExampleState extends State<SharedPreferencesExample> {
  final TextEditingController dataController = TextEditingController();
  String name = "";

  void saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("nameKey", dataController.text);
    showSnackBar(context, "Data Saved");
  }

  void getData() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString("nameKey")!;
    showSnackBar(context, "Saved Data $name");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shared Preferences"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(children: [
          CommonTextField(
            controller: dataController,
            hintText: "Enter Anything",
            icon: Icons.person,
          ),
          const SizedBox(
            height: 40,
          ),
          CommonbButton(
            onTap: () {
              saveData();
            },
            text: "Save Data",
          ),
          const SizedBox(
            height: 40,
          ),
          CommonbButton(
            onTap: () {
              getData();
            },
            text: "Get Data",
          ),
        ]),
      ),
    );
  }
}
