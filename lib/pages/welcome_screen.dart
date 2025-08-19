import 'package:flutter/material.dart';
import 'package:movies_app/pages/Movies_List_Display_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave/config.dart';
import 'package:wave/wave.dart';

import 'login_screen.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  bool? _islogin;

  void checkLogin() async {
    final shredpref = await SharedPreferences.getInstance();
    final login = shredpref.getBool("login") ?? false;
    print("login$login");
    setState(() {
      _islogin = login;
    });
    print("isssssssslogin$_islogin");
  }
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkLogin();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          WaveWidget(
            config: CustomConfig(
              durations: [6000],
              heightPercentages: [0.4],
              gradients: [
                [Colors.redAccent, Colors.red],
              ],
            ),
            size: Size(double.infinity, MediaQuery
                .of(context)
                .size
                .height * 1),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.all(34.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 35)),
                  SizedBox(height: 20),
                  Text(
                    "Discover movies that match your mood. \n from blockbusters to hidden gems...",
                    style: TextStyle(fontSize: 17, color: Colors.grey.shade300),
                  ),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(34.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  print("login pushing$_islogin");
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                        _islogin == null || _islogin == false
                            ? LoginScreen()
                            : MoviesListDisplay()
                      // {
//                         if (_islogin == null) {
//                           return Scaffold(
//                             body: Center(child: CircularProgressIndicator.adaptive()),
//                           );
//                         }
//                         else if (_islogin == false) {
//                           return LoginScreen();
//                         }
//                         else () {
// ;                          return MoviesListDisplay();
//                         }
//                       },
                    ),
                  );
                },
                icon: Icon(Icons.arrow_forward),
                label: Text("Continue...", style: TextStyle(fontSize: 17)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
