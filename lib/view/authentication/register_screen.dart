import 'dart:math';

import 'package:ai39a/model/user_model.dart';
import 'package:ai39a/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool visibility = true;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextFormField(
            key: Key("registerEmail"),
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
            key: Key("registerPassword"),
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

          TextFormField(
            key: Key("registerName"),
            controller: nameController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              // label: Text("Email"),
              hint: Text("full name"),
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
            key: Key("registerAddress"),
            controller: addressController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              // label: Text("Email"),
              hint: Text("kathmandu"),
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
            key: Key("registerContact"),
            controller: contactController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              // label: Text("Email"),
              hint: Text("98*******"),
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
          SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              key: Key("btnRegister"),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final success = await vm.register(
                  emailController.text,
                  passwordController.text,
                );
                if (success) {
                  final model = UserModel(
                    id: vm.userId ?? "",
                    name: nameController.text,
                    address: addressController.text,
                    contact: contactController.text,
                    email: emailController.text,
                  );
                  final response = await vm.addUser(vm.userId ?? "", model);
                  if (response) {
                    Navigator.pop(context);
                  } else {
                    Fluttertoast.showToast(msg: vm.error.toString());
                  }
                } else {
                  Fluttertoast.showToast(msg: vm.error.toString());
                }
              },
              child: Text("Register"),
            ),
          ),
        ],
      ),
    );
  }
}
