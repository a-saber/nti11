
import 'package:flutter/material.dart';
import 'package:nti11/scroll_screen.dart';

import 'input_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Lexend_Deca'
      ),
      debugShowCheckedModeBanner: false,
      home: InputScreen() );
  }
  
}
