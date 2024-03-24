import 'package:firstflutter/stakeboard/stake_model.dart';
import 'package:http/http.dart' as http;

String uri = "https://www.cheapshark.com/api/1.0/deals?upperPrice=15";

class UserService {
  Future<List<UserService>> getData() async {
    List<UserService> userModel = [];
    //wait for data to come async
    try {
      http.Response res = await http.get(Uri.parse(uri));
      print("The status code is ${res.statusCode}");
      if (res.statusCode == 200) {
        userModel = userModelFromJson(res.body).cast<UserService>();
      }
      print(res.body);
    } catch (e) {
      print(e.toString());
    }
    return userModel;
  }
}
