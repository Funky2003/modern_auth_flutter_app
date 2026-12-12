import 'package:flutter/material.dart';

import 'features/welcome /welcome_screen.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Urbanist",
        scaffoldBackgroundColor: Colors.white
      ),
      home: const WelcomeScreen(),
    )
  );
}

