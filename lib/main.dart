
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
          centerTitle: true,
          title: Text('Task'),
          actions: [
            Icon(Icons.search)
          ],
        ),

        body: Column(
          children: [
            Text("Chat"),
            SizedBox(
              height: 70,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index){
                  return Column(
                    children: [
                      Icon(Icons.person),
                      Text('Username')
                    ],
                  );
                },
                separatorBuilder: (context, index){
                  return SizedBox(width: 20,);
                },
                itemCount: 50,
              ),
            ),
          
           SizedBox(
              height: 200,
              child: ListView.separated(
                itemBuilder: (context, index){
                  return CustomWidget();
                },
                separatorBuilder: (context, index){
                  return SizedBox(height: 20,);
                },
                itemCount: 50,
              ),
            ),
          
          
          ],
        ),
        // body: SingleChildScrollView(
        //   child: Column(
        //     children: [
        //       for(int i=0; i<10; i++)
        //       CustomWidget(),
        //    ],
        //   ),
        // ),

      ),
    );
  }
  
}

class CustomWidget extends StatelessWidget {
  const CustomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.blue,
                  width: 4
                ),
                borderRadius: BorderRadius.circular(15)
              ),
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.amber,
                  ),
                  SizedBox(width: 20,),
              
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hi'),
                        Text('username username username username username',
                        maxLines: 1, overflow: TextOverflow.ellipsis,),
                      ],
                    ),
                  ),
              
              
                  // Spacer(),
                  Icon(Icons.check)
                ],
              ),              
            );
  }
}

