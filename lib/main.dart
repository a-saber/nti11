
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index){
                  return Column(
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage('assets/images/GettyImages-1315607788 3 (5).png'))
                        ),
                      ),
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
          
            SvgPicture.asset("assets/images/OBJECTS012 (5).svg",
            height: 100, width: 100,)

          //  Expanded(
          //    child: ListView.separated(
          //      itemBuilder: (context, index){
          //        return CustomWidget();
          //      },
          //      separatorBuilder: (context, index){
          //        return SizedBox(height: 20,);
          //      },
          //      itemCount: 50,
          //    ),
          //  ),
          
          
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
                    backgroundImage: NetworkImage('https://mir-s3-cdn-cf.behance.net/project_modules/fs_webp/b9cd58102281863.5f32ee45da5ef.png',
                    ),
                  ),
                  // Image.network("https://mir-s3-cdn-cf.behance.net/project_modules/fs_webp/b9cd58102281863.5f32ee45da5ef.png",
                  // height: 50, width: 50,),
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

