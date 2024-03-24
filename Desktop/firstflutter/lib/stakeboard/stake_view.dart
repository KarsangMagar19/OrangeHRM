import 'package:firstflutter/stakeboard/stake_model.dart';
import 'package:firstflutter/stakeboard/stake_service.dart';
import 'package:flutter/material.dart';

class StakeView extends StatefulWidget {
  const StakeView({super.key});

  @override
  State<StakeView> createState() => _StakeViewState();
}

class _StakeViewState extends State<StakeView> {
  final useService = UserService();
  List<UserModel> userData = [];
  bool isLoading = false;
  void initState() {
    super.initState();
    fetchUserData();
  }

  void fetchUserData() async {
    setState(() {
      isLoading = true;
    });
    userData = (await useService.getData()).cast<UserModel>();
    print(userData);
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: userData.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.grey,
                  child: Column(
                    children: [
                      Text(userData[index].dealId),
                      Text(userData[index].dealRating),
                      Text(userData[index].gameId),
                      Text(userData[index].internalName),
                      Text(userData[index].metacriticLink),
                      Text(userData[index].normalPrice),
                      Text(userData[index].salePrice),
                    ],
                  ),
                );
              }),
    );
  }
}
