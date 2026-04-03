
import 'package:flutter/material.dart';
import 'package:flutter_projects/screens/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Favourite Places',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(backgroundColor: Colors.orangeAccent),
        scaffoldBackgroundColor: Colors.orangeAccent[100],
        textTheme: const TextTheme(bodyLarge: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),

        bodyMedium: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 18
        ),
        bodySmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.normal
        )),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,

            foregroundColor: Colors.white,
            textStyle: TextStyle(fontSize: 18,fontWeight: FontWeight.w500)
          ),

        ),

        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
