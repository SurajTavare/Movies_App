import 'package:flutter/material.dart';
import 'package:movies_app/pages/Movies_List_Display_screen.dart';
import 'package:movies_app/pages/signup_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave/config.dart';
import 'package:wave/wave.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          WaveWidget(
            config: CustomConfig(
              gradients: [
                [Colors.redAccent, Colors.red],
              ],
              durations: [6000],
              heightPercentages: [0.20],
            ),
            size: Size(double.infinity, MediaQuery.of(context).size.height * 1),
          ),
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.all(45.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 45),
                  SizedBox(
                    width: 350,
                    child: TextField(
                      decoration: InputDecoration(
                        labelStyle: TextStyle(color: Colors.white),
                        label: Text("Email"),
                        hintText: "Ex. abc@gmail.com",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: 350,
                    child: TextField(
                      decoration: InputDecoration(
                        labelStyle: TextStyle(color: Colors.white),
                        label: Text("Password"),
                        hintText: "Password",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                    ),
                  ),
                  SizedBox(height: 45),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(elevation: 10),
                    onPressed: () async {
                      final sharedPref = await SharedPreferences.getInstance();
                      sharedPref.setBool("login", true);
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> MoviesListDisplay()));


                    },
                    child: Text("Login", style: TextStyle(fontSize: 20)),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("create account ", style: TextStyle(fontSize: 15)),
                      TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage()));
                        },
                        child: Text(
                          "Sing in",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontStyle: FontStyle.italic,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
