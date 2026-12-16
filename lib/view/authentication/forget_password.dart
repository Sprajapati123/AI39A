import 'package:ai39a/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextFormField(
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

          SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white
                ),
                onPressed: () async{
                  final res = await vm.forgetPassword(emailController.text);
                  if(res){
                   Fluttertoast.showToast(msg: "email link sent to ${emailController.text}");
                   Navigator.pop(context);
                  }else {
                   Fluttertoast.showToast(msg: vm.error.toString());

                  }
                }, child: Text("Forget Password")),
          ),
        ],
      ),
    );
  }
}
