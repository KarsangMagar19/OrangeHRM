import 'package:firstflutter/user_details/one_user_detail.dart';
import 'package:firstflutter/user_details/user_model.dart';
import 'package:firstflutter/user_details/user_service.dart';
import 'package:flutter/material.dart';

class FutureBuilderScreen extends StatefulWidget {
  const FutureBuilderScreen({super.key});

  @override
  State<FutureBuilderScreen> createState() => _FutureBuilderScreenState();
}

class _FutureBuilderScreenState extends State<FutureBuilderScreen> {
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
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OneUserDetails(
                          titleText: "String",
                          userData: userData[index],
                        ),
                      ),
                    );
                  },
                  child: Card(
                    color: Colors.grey,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(userData[index].avatar),
                        ),
                        Column(
                          children: [
                            Text(
                              "First Name: ${userData[index].firstName}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Last Name: ${userData[index].lastName}",
                              style: TextStyle(fontSize: 16),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Email: ${userData[index].email}",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        )
                      ]),
                    ),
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
