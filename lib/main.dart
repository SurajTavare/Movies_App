import 'package:flutter/material.dart';
import 'package:movies_app/pages/Movies_List_Display_screen.dart';
import 'package:movies_app/pages/login_screen.dart';
import 'package:movies_app/pages/welcome_screen.dart';
import 'package:movies_app/providers/movies_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
      ChangeNotifierProvider(
          create:(context)=>moviesProvider(),
          child: const MyApp())
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF5B2C6F),
          primary: Color(0xFF4A148C),
          secondary: Color(0xFFE91E63),
          surface: Color(0xFF1E1E1E),
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.white,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 35,
            color: Colors.purple,
            fontWeight: FontWeight.bold,
          ),
        ),

        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(
          iconSize: 30,
            foregroundColor: Colors.pink
          ),
        ),
      ),
      home: WelcomePage(),
    );
  }
}
