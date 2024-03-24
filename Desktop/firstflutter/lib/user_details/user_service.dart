import 'package:firstflutter/user_details/user_model.dart';
//import 'package:firstflutter/user_details/user_model.dart';
import 'package:http/http.dart' as http;

String uri = "https://random-data-api.com/api/v2/users?size=10";

class UserService {
  Future<List<UserModel>> getData() async {
    List<UserModel> userModel = [];
    //wait for data to come async
    try {
      http.Response res = await http.get(Uri.parse(uri));
      print("The status code is ${res.statusCode}");
      if (res.statusCode == 200) {
        userModel = userModelFromJson(res.body);
      }
      print(res.body);
    } catch (e) {
      print(e.toString());
    }
    return userModel;
  }
}
