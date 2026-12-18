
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


        body: Column(
          children: [
            Text("Welcome"),
            Center(
              child: Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  // color: Colors.blue,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20)
                  ),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.red,
                      width: 5
                    )
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.blue,
                      Colors.blue,
                      Colors.black
                    ]),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 10,
                        spreadRadius: 15,
                        offset: Offset(0, -5)
                      )
                    ]
                  // shape: BoxShape.circle
                ),
              alignment: Alignment.topCenter,
              child: Icon(Icons.favorite),
             
              ),
            )


            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Icon(Icons.check),
            //     Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         Text('Hi'),
            //         Text('username@gmail.com'),
            //       ],
            //     ),
            //     Icon(Icons.favorite)
            //   ],
            // )
          ],
        ),
     
      ),
    );
  }
  
}

