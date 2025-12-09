import 'dart:convert';
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'package:http/http.dart' as http;

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final username = TextEditingController();
  final password = TextEditingController();
  //final confirmPassword = TextEditingController();

  Future<void> insertrecord() async {
    if(username.text!=""||password.text!="")
    {
        try{
          String uri="http://10.0.12.162/event_api/insert_record.php";
          var res=await http.post(Uri.parse(uri),body:{
            "name":username.text,
            "pass":password.text
          });

          var response=jsonDecode(res.body);
          if(response["success"]=="true")
          {
            print("Record Inserted");
            username.text="";
            password.text="";
          }
          else{
            print("some issue");
          }
        }
        catch(e){
          print(e);
        }
    }
    else
    {
      print("please fill all fields");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  // Username Field
                  TextFormField(
                    controller: username,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Username is required";
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: "Username",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Password Field
                  TextFormField(
                    controller: password,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Password is required";
                      }
                      return null;
                    },
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Confirm Password Field
                 /* TextFormField(
                    controller: confirmPassword,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Confirm password is required";
                      }
                      return null;
                    },
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Confirm Password",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),*/

                  // Sign Up Button
                  ElevatedButton(
                    onPressed: (){
                      insertrecord();
                    },
                    child: const Text("SIGN UP"),
                  ),

                  // Redirect to Login
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const LoginScreen()),
                          );
                        },
                        child: const Text("LOGIN"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
   // );
  }
}
