import 'package:flutter/material.dart';

var countries = [
  "Egypt",
  "USA",
  'UAE'
];
class InputScreen extends StatefulWidget {
   const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {

  bool isSecure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Input'),),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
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
                obscureText: isSecure,
                obscuringCharacter: '*',
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isSecure = !isSecure;
                    });
                  }, icon: Icon( isSecure? Icons.visibility: Icons.visibility_off)),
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
            ,
              SizedBox(height: 20,),
          
              DropdownButtonFormField(
                items: countries.map(
                  (country)=> DropdownMenuItem(
                    value: country,
                    child: Text(country))
                ).toList(),
                // items: [
                //   DropdownMenuItem(
                //     value: 1,
                //     child: Text('One')
                //   ),
                //   DropdownMenuItem(
                //     value: 2,
                //     child: Text('Two')
                //   ),
                // ], 
                onChanged: (v) {
                  print("selected $v");
                },
          
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  // suffixIcon: Icon(Icons.search),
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
            ,
          
            SizedBox(height: 20,),
          
            MyCheckBox(),

            SizedBox(height: 20,),

            SizedBox(
              width: 250,
              child: ElevatedButton(
                onPressed: (){}, 
                child: Text('Button 01'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(5),
                    // side: BorderSide(
                    //   color: Colors.black
                    // )
                  ),
                  elevation: 10,
                  shadowColor: Colors.red
                ),
              ),
            ),

            TextButton(onPressed: (){}, child: Text('Button 02'),
            style: TextButton.styleFrom(
               backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(5),
                    // side: BorderSide(
                    //   color: Colors.black
                    // )
                  ),
                  elevation: 10,
                  shadowColor: Colors.red
            ),
            ),

            IconButton(onPressed: (){}, icon: Icon(Icons.add))
            
            ],
          ),
        ),
      ),
    );
  }
}

class MyCheckBox extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return MyCheckBoxState();
  }
}

class MyCheckBoxState extends State<StatefulWidget>{
  
    bool myCheckBox = false;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      checkColor: Colors.black,
      activeColor: Colors.blue,
      title: Text('Terms & Conditions'),
      subtitle: Text('I have read and accepted'),
      value: myCheckBox, onChanged: (newValue){
            setState(() {
              myCheckBox = newValue??false;
            });
            print(newValue);
          });
  }

}