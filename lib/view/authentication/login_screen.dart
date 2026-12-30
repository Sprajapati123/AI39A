import 'dart:math';

import 'package:ai39a/constants/app_images.dart';
import 'package:ai39a/view/authentication/forget_password.dart';
import 'package:ai39a/view/authentication/register_screen.dart';
import 'package:ai39a/view/authentication/widgets/social_media_card.dart';
import 'package:ai39a/view/dashboard/dashboard_screen.dart';
import 'package:ai39a/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool visibility = true;



  saveToLocal(String uid) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('userId', uid);
  }

  @override
  Widget build(BuildContext context) {

    final vm = context.watch<UserViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              "Sign In",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.blue,
              ),
            ),
          ),
          SizedBox(height: 15),
          Center(
            child: Text(
              "Welcome Back",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.grey,
              ),
            ),
          ),

          Row(
            children: [
              Expanded(
                child: SocialMediaCard(
                  label: "Facebook",
                  imagePath: facebookIcon,
                ),
              ),
              Expanded(
                child: SocialMediaCard(imagePath: googleIcon, label: "Google"),
              ),
            ],
          ),

          Row(
            children: [
              Expanded(
                child: Divider(color: Colors.grey, thickness: 1, height: 1),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10.0, right: 10),
                child: Text("OR"),
              ),
              Expanded(
                child: Divider(color: Colors.grey, thickness: 1, height: 1),
              ),
            ],
          ),

          TextFormField(
            key: Key("loginEmail"),
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              // label: Text("Email"),
              hint: Text("abc@gmail.com"),
              filled: true,
              fillColor: Colors.grey.shade100,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),

              // errorBorder: ,
              // disabledBorder: ,
            ),
          ),

          SizedBox(height: 20),
          TextFormField(
            key: Key("loginPassword"),
            controller: passwordController,
            keyboardType: TextInputType.text,
            obscureText: visibility,
            decoration: InputDecoration(
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Icon(
                  visibility == true ? Icons.visibility : Icons.visibility_off,
                ),
              ),
              // prefixIcon: Icon(Icons.password),
              // label: Text("Email"),
              hint: Text("*******"),
              filled: true,
              fillColor: Colors.grey.shade100,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),

              // errorBorder: ,
              // disabledBorder: ,
            ),
          ),
          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ForgetPasswordScreen(),
                    ),
                  );
                },
                child: Text("Forget Password"),
              ),
            ],
          ),

          vm.loading
              ? CircularProgressIndicator()
              : SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: ElevatedButton(
                    key: Key("btnLogin"),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () async {
                      final success = await vm.login(
                        emailController.text,
                        passwordController.text,
                      );
                      if (success) {
                        saveToLocal(vm.userId ?? "");
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DashboardScreen(),));
                      } else {
                        Fluttertoast.showToast(msg: vm.error.toString());
                      }
                    },
                    child: Text("Log In"),
                  ),
                ),

          TextButton(
            key: Key("btnGoToRegister"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RegisterScreen()),
              );

              // Navigator.pop(context);
            },
            child: Text("Don't have an account? Sign up"),
          ),
        ],
      ),

      // bottomNavigationBar: ,
      // drawer: ,
      // floatingActionButton: ,
    );
  }
}
