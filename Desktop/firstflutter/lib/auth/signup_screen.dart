import 'package:firstflutter/auth/auth_service.dart';
import 'package:firstflutter/common/common_button.dart';
import 'package:firstflutter/common/common_textfield.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final AuthService authService = AuthService();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void singUpUser() {
    authService.signUpUser(
        context: context,
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        address: addressController.text.trim(),
        contact: contactController.text.trim());
  }

  @override
  void dispose() {
    super.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    addressController.dispose();
    contactController.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 24,
        ),
        title: const Text("Sign Up Screen"),
      ),
      body: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CommonTextField(
                      controller: firstNameController,
                      hintText: "First Name",
                      icon: Icons.person),
                  const SizedBox(
                    height: 15,
                  ),
                  CommonTextField(
                      controller: lastNameController,
                      hintText: "Last Name",
                      icon: Icons.person),
                  const SizedBox(
                    height: 15,
                  ),
                  CommonTextField(
                      controller: emailController,
                      hintText: "Email",
                      icon: Icons.email),
                  const SizedBox(
                    height: 15,
                  ),
                  CommonTextField(
                      obscureText: true,
                      controller: passwordController,
                      hintText: "Password",
                      icon: Icons.key),
                  const SizedBox(
                    height: 15,
                  ),
                  CommonTextField(
                      controller: addressController,
                      hintText: "Address",
                      icon: Icons.location_on),
                  const SizedBox(
                    height: 15,
                  ),
                  CommonTextField(
                      keyBoardType: TextInputType.phone,
                      controller: contactController,
                      hintText: "Contact",
                      icon: Icons.call),
                  const SizedBox(
                    height: 15,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  CommonbButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          singUpUser();
                        }
                      },
                      text: "Sign Up"),
                  const SizedBox(
                    height: 15,
                  ),
                  // CommonbButton(
                  //     onTap: () {
                  //       Navigator.pushNamed(context, 'home_screen');
                  //     },
                  //     text: " Go to Login Page"),
                ],
              ),
            )),
      ),
    );
  }
}
