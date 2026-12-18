
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          leading: Icon(Icons.arrow_back),
          title: Text("Home"),
          centerTitle: true,
          actions: [
            Icon(Icons.check),
            Icon(Icons.favorite),
            Text('data')
          ],
        ),

        body: Container(
          width: double.infinity,
          color: Colors.blueGrey,
          child: Row(
          children: [

            // Text("Hello ", style: TextStyle(
            //   fontSize: 50,
            //   color: Colors.red,
            //   fontWeight: FontWeight.w900,
            //   decoration: TextDecoration.underline,
            //   decorationThickness: 5,
            //   decorationColor: Colors.blue,
            //   decorationStyle: TextDecorationStyle.wavy
            // ),),

            Text('World'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check),
                Text("data data data data")
              ],
            )
          ],
        ),
      
        )
      ),
    );
  }
  
}

