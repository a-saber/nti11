
import 'package:flutter/material.dart';
import 'package:nti11/scroll_screen.dart';

import 'choose_image_screen.dart';
import 'input_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Lexend_Deca',
        scaffoldBackgroundColor: Color(0xFFF3F5F4)
      ),
      debugShowCheckedModeBanner: false,
      home: ChooseImageScreen() );
  }
  
}

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Screen 1"),
      ),
      body: TextButton(
        onPressed: (){
          Navigator.push(context, 
          MaterialPageRoute(builder: (context)=> Screen2()));
        }, 
        child: Text('Go To 2')),
    );
  }
}
class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Screen 2"),
      ),
       body: TextButton(
        onPressed: (){
          Navigator.pushAndRemoveUntil(
            context, 
          MaterialPageRoute(builder: (context)=> Screen3()),
          (r)=> false
          );
        }, 
        child: Text('Go To 3')),
    );
  }
}
class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Screen 3"),
      ),
    );
  }
}
