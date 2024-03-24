import 'package:firstflutter/common/common_button.dart';
import 'package:firstflutter/common/common_textfield.dart';
import 'package:firstflutter/guessgender/user_gender_model.dart';
import 'package:firstflutter/guessgender/user_gender_service.dart';
import 'package:firstflutter/utils/utils.dart';
import 'package:flutter/material.dart';

class UserGenderView extends StatefulWidget {
  const UserGenderView({super.key});

  @override
  State<UserGenderView> createState() => _UserGenderViewState();
}

class _UserGenderViewState extends State<UserGenderView> {
  final genderController = TextEditingController();
  final guessGenderService = GenderService();

  String gender = "";
  late GenderModel genderModel;
  GenderModel? genderModel1;
  bool isLoading = false;
  void getTry() async {
    genderModel1 = await guessGenderService.checkIdentityTry(
        predictionName: genderController.text, context: context);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Check your Gender"),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            const SizedBox(
              height: 15,
            ),
            CommonTextField(
                controller: genderController,
                hintText: "Name",
                icon: Icons.person),
            const SizedBox(
              height: 15,
            ),
            CommonbButton(
              onTap: () {
                //print("hello");
                if (genderController.text.isEmpty) {
                  showSnackBar(context, "please enter your name");
                } else {
                  getTry();
                }
                // if (!formKey.currentState!.validate()) {}
              },
              text: "Checked Your Gender ",
            ),
            const SizedBox(
              height: 30,
            ),
            Text(genderModel1?.gender ?? ""),
          ],
        ),
      ),
    );
  }
}
