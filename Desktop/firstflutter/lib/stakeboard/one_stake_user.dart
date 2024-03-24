import 'package:firstflutter/stakeboard/stake_model.dart';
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
        title: Text(widget.userData.internalName),
        actions: [
          CircleAvatar(
            backgroundImage: NetworkImage(widget.userData.thumb),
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
                  widget.userData.thumb,
                  height: 150,
                  width: 150,
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text("${widget.userData.internalName}${widget.userData.gameId}"),
            SizedBox(
              height: 30,
            ),
            Text(widget.userData.dealId),
            SizedBox(
              height: 5,
            ),
            Text(widget.userData.dealRating),
            SizedBox(
              height: 5,
            ),
            Text(widget.userData.normalPrice),
            SizedBox(
              height: 5,
            ),
            Text(widget.userData.savings),
          ],
        ),
      ),
    );
  }
}
