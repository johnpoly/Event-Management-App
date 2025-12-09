// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:event_management_app/screens/signup.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'home_screen.dart'; // Import the HomeScreen instead of HomePage
import 'package:http/http.dart' as http;


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final username = TextEditingController();
  final password = TextEditingController();
  bool isVisible = false;

  List userdata=[];

  Future<void> getrecord() async{
    String uri="http://10.0.12.162/event_api/check_user.php";
    try{
          var response=await http.get(Uri.parse(uri));

          setState(() {
            userdata=jsonDecode(response.body);
          });
          
        }
        catch(e){
          print(e);
        }
  }

  @override
  void initState() {
    getrecord();
    super.initState();
  }

  // Method to handle login
  Future<void> _login() async {
    //for(int i=0;i<=userdata.length;i++){
    if(username.text=="admin" && password.text=="1234")
    {
      print("succes");
        // Login successful, navigate to HomeScreen
        ScaffoldMessenger.of(context as BuildContext).showSnackBar(const SnackBar(
          content: Text('Login successful!'),
        ));
        Navigator.pushReplacement(
            context as BuildContext, MaterialPageRoute(builder: (context) => HomeScreen()));
    } 
    else {
        // Show error message if login fails
        ScaffoldMessenger.of(context as BuildContext).showSnackBar(const SnackBar(
          content: Text('Invalid username or password!'),
        ));
    }//}
    /*
    if (formKey.currentState!.validate()) {
      // Query the user from the database
      final user = await _dbHelper.getUser(username.text, password.text);

      if (user != null) {
        // Login successful, navigate to HomeScreen
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Login successful!'),
        ));
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => HomeScreen()));
      } else {
        // Show error message if login fails
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Invalid username or password!'),
        ));
      }
    }
    */
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  // Username Field
                  Image.asset(
                    "lib/assets/login.png",
                    width: 210,
                  ),
                  const SizedBox(height: 15),
                  Container(
                    margin: const EdgeInsets.all(8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color.fromARGB(255, 106, 132, 63)
                          .withOpacity(.2),
                    ),
                    child: TextFormField(
                      controller: username,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Username is required";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        icon: Icon(Icons.person),
                        border: InputBorder.none,
                        hintText: "Username",
                      ),
                    ),
                  ),

                  // Password Field
                  Container(
                    margin: const EdgeInsets.all(8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color.fromARGB(255, 106, 132, 63)
                          .withOpacity(.2),
                    ),
                    child: TextFormField(
                      controller: password,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Password is required";
                        }
                        return null;
                      },
                      obscureText: !isVisible,
                      decoration: InputDecoration(
                        icon: const Icon(Icons.lock),
                        border: InputBorder.none,
                        hintText: "Password",
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isVisible = !isVisible;
                            });
                          },
                          icon: Icon(isVisible
                              ? Icons.visibility
                              : Icons.visibility_off),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Login Button
                  Container(
                    height: 60,
                    width: MediaQuery.of(context).size.width * .9,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color.fromARGB(255, 106, 132, 63),
                    ),
                    child: TextButton(
                      onPressed:(){Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                      }, // Call login method here
                      child: const Text(
                        "LOGIN",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),

                  // Sign Up Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton(
                        onPressed: () {
                          // Navigate to sign up
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignUp()),
                          );
                        },
                        child: const Text("SIGN UP"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
  }
}
