import 'package:firstflutter/user_details/user_model.dart';
import 'package:flutter/material.dart';

class OneUserDetails extends StatefulWidget {
  final String titleText;
  final UserModel userData;
  const OneUserDetails(
      {super.key, required this.titleText, required this.userData});

  @override
  State<OneUserDetails> createState() => _OneUserDetailsState();
}

class _OneUserDetailsState extends State<OneUserDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.userData.firstName),
        actions: [
          CircleAvatar(
            backgroundImage: NetworkImage(widget.userData.avatar),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            ClipOval(
              child: Container(
                color: Colors.blueGrey,
                child: Image.network(
                  widget.userData.avatar,
                  height: 150,
                  width: 150,
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text("${widget.userData.firstName}${widget.userData.lastName}"),
            SizedBox(
              height: 30,
            ),
            Text(widget.userData.email),
            SizedBox(
              height: 5,
            ),
            Text(widget.userData.dateOfBirth),
            SizedBox(
              height: 5,
            ),
            Text(widget.userData.gender),
            SizedBox(
              height: 5,
            ),
            Text(widget.userData.phoneNumber),
            SizedBox(
              height: 5,
            ),
            Text("Social Insurance Number:"),
            Text(widget.userData.socialInsuranceNumber),
          ],
        ),
      ),
    );
  }
}
