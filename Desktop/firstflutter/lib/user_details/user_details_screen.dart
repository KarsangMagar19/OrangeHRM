import 'package:firstflutter/user_details/user_model.dart';
import 'package:firstflutter/user_details/user_service.dart';
import 'package:flutter/material.dart';

class UserDetailScreen extends StatefulWidget {
  const UserDetailScreen({super.key});

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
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
    userData = await useService.getData();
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
                      Text(userData[index].firstName),
                      Text(userData[index].lastName),
                      Text(userData[index].email),
                    ],
                  ),
                );
              }),
    );
  }
}
