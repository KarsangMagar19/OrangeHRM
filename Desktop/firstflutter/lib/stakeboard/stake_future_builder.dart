import 'package:firstflutter/stakeboard/one_stake_user.dart';
import 'package:firstflutter/stakeboard/stake_model.dart';
import 'package:firstflutter/stakeboard/stake_service.dart';
import 'package:flutter/material.dart';

class StakeFutureBuilderScreen extends StatefulWidget {
  const StakeFutureBuilderScreen({super.key});

  @override
  State<StakeFutureBuilderScreen> createState() =>
      _StakeFutureBuilderScreenState();
}

class _StakeFutureBuilderScreenState extends State<StakeFutureBuilderScreen> {
  final useService = UserService();
  List<UserModel> userData = [];
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Users List",
          ),
        ),
      ),
      body: FutureBuilder(
        future: useService.getData(),
        builder: (context, AsyncSnapshot snapShot) {
          if (snapShot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapShot.hasError) {
            return Center(
              child: Text(
                snapShot.error.toString(),
              ),
            );
          } else if (!snapShot.hasData) {
            return Center(
              child: Text("No data available"),
            );
          } else {
            userData = snapShot.data;
            return ListView.builder(
              itemCount: userData.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.grey,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(userData[index].thumb),
                      ),
                      Column(
                        children: [
                          Text(
                            "game id: ${userData[index].gameId}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "deal id: ${userData[index].dealId}",
                            style: TextStyle(fontSize: 16),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Name: ${userData[index].internalName}",
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      )
                    ]),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
