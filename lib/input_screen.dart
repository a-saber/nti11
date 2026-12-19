import 'package:flutter/material.dart';

class InputScreen extends StatelessWidget {
  const InputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Input'),),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextFormField(
              enabled: true,
              style: TextStyle(
                // fontWeight: FontWeight.w900
              ),

              onFieldSubmitted: (input) {
                print(input);
              },

              onChanged: (input) {
                print(input);
              },
              onTap: ()async {
                // var selectedDate = await showDatePicker(
                //   context: context, 
                //   firstDate: DateTime(1900, 1, 1), 
                //   lastDate: DateTime.now()
                // );
                // showTimePicker(context: context, initialTime: TimeOfDay.now());
                // print(selectedDate);
              },
              decoration: InputDecoration(
                labelText: 'Email',
              
                hintText: 'Enter Your Email',
                hintStyle: TextStyle(
                  color: Colors.blue
                ),
                filled: true,
                fillColor: Colors.grey,
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Colors.grey
                  )
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Colors.blue
                  )
                ),
                disabledBorder: UnderlineInputBorder()
              ),
            )
          ],
        ),
      ),
    );
  }
}