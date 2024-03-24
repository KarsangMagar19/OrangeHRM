import 'package:firstflutter/auth/auth_service.dart';
import 'package:firstflutter/auth/signup_screen.dart';
import 'package:firstflutter/common/common_button.dart';
import 'package:firstflutter/common/common_dialog.dart';
import 'package:firstflutter/common/common_textfield.dart';
import 'package:firstflutter/multiple_values.dart';
import 'package:firstflutter/single_value.dart';
import 'package:firstflutter/utils/utils.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/home_screen";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService authService = AuthService();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void singUpUser() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      showSnackBar(context, "Please enter all the required fields");
    } else {
      showDialogBox(context: context, text: "Loggin in.....");
      authService.login(
          context: context,
          email: emailController.text.trim(),
          password: passwordController.text.trim());
    }
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login Page"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(
                        image: AssetImage("assets/flutter.png"),
                        height: 100,
                        width: 100,
                      ),
                      Text(
                        "Flutter",
                        style: TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                    ],
                  ),
                  CommonTextField(
                      controller: emailController,
                      hintText: "email",
                      icon: Icons.email),
                  CommonTextField(
                      obscureText: true,
                      controller: passwordController,
                      hintText: "password",
                      icon: Icons.key),
                  const Text(
                    "Forget Pasword",
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  CommonbButton(
                    onTap: () {
                      singUpUser();
                      Navigator.pushNamed(context, SingleValueScreen.routeName,
                          arguments: "App Bar Text");
                      // Navigator.pushNamed(
                      //   context,
                      //   MultipleValueScreen.routeName,
                      //   arguments: {
                      //     "childText": "hello how are you",
                      //     "titleText": "Title"
                      //   },
                      // );

                      // if (!formKey.currentState!.validate()) {}
                    },
                    text: "Login ",
                  ),
                  SizedBox(
                    height: 40,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("New user?"),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const SignUp()));
                        },
                        child: Text(
                          "Create a new Account",
                          style: TextStyle(
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

//   void login() {
//     if (emailController.text != "karsangmagar19@gmail.com") {
//       showSnackBar(context, "Incorect Email");
//     } else if (passwordController.text != "12345") {
//       showSnackBar(context, "Incorrect password");
//     } else {
//       showSnackBar(context, "Successfully logged in");
//     }
//   }
// }
}
