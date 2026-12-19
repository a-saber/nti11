import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ChooseImageScreen extends StatefulWidget {
  const ChooseImageScreen({super.key});

  @override
  State<ChooseImageScreen> createState() => _ChooseImageScreenState();
}

class _ChooseImageScreenState extends State<ChooseImageScreen> {

  XFile? image;
  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      drawer: Drawer(
        child: Column(
          children: [
            SizedBox(height: 50,),
            ListTile(
              onTap: (){},
              title: Text('Profile'),
              subtitle: Text('You can update your profile'),
              trailing: Icon(Icons.arrow_forward),
            )
          ],
        ),
      ),
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Colors.green,
        onPressed: (){}, 
      child: Icon(Icons.add, color: Colors.white,),),    
      body: Column(
        children: [

          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: 0.36 * MediaQuery.of(context).size.height,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: image == null ?
                    AssetImage('assets/images/GettyImages-1315607788 3 (5).png')
                    :
                    FileImage(File(image!.path))
                  )
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.black.withValues(alpha:  0.2)
                  ),
                  onPressed: () async{
                        final picker = ImagePicker();
                        image = await picker.pickImage(source: ImageSource.gallery);

                        setState(() {});
                  }, child: Text('Pick Image', style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400
                  ),)),
              )

            ],
          ),
          // ElevatedButton(
          //   onPressed: () async{
          //     final picker = ImagePicker();
          //     image = await picker.pickImage(source: ImageSource.gallery);

          //   setState(() {});
          //   }, 
          //   child: Text('Pick Image')),
          //   SizedBox(height: 20,),
          //   if(image != null)
          //   Image.file(File(image!.path), height: 200,width: 200,)
        ],
      ),
    );
  }
}