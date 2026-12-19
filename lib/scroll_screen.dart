import 'package:flutter/material.dart';

class ScrollScreen extends StatelessWidget {
  const ScrollScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Task'),
          actions: [
            Icon(Icons.search)
          ],
        ),

        body: Column(
          children: [
            CustomSearchBar(),
        
            SizedBox(height: 20,),
            
            SizedBox(
              height: 100,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => OnlineUserBuilder(), 
                separatorBuilder: (context, index) => SizedBox(width: 20,), 
                itemCount: 20
              ),
            ),

            SizedBox(height: 20,),

            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemBuilder: (context, index) => UserChatBuilder(), 
                separatorBuilder: (context, index) => SizedBox(height: 20,), 
                itemCount: 50
              ),
            ),
               
          
          ],
        ),
      

      );
  }
}


class UserChatBuilder extends StatelessWidget {
  const UserChatBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRAfS9Q-I__Bq6iuOceI9waY0nUhRJKJ6HI5slcI7QNVdM8c6wOahVPpI&s=10"
              ),
            ),

            CircleAvatar(
              radius: 7,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                backgroundColor: Colors.green,
                radius: 5,
              ),
            )
          ],
        ),
        SizedBox(width: 20,),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('User Name'),
              Text('Your messahe shows here here here here', style: TextStyle(
                color: Colors.grey
              ),maxLines: 1, overflow: TextOverflow.ellipsis,),
            ],
          ),
        )
      ],
    );
  }
}

class OnlineUserBuilder extends StatelessWidget {
  const OnlineUserBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRAfS9Q-I__Bq6iuOceI9waY0nUhRJKJ6HI5slcI7QNVdM8c6wOahVPpI&s=10"),
        ),
        SizedBox(height: 10,),
        Text('User Name')
      ],
    );
  }
}

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage('assets/images/GettyImages-1315607788 3 (5).png'),
          ),
          SizedBox(width: 20,),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey
                ),
                borderRadius: BorderRadius.circular(15)
              ),
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey,),
                  Expanded(
                    child: Text('Find Your Friends', style: TextStyle(
                      color: Colors.grey
                    ),maxLines: 1, overflow: TextOverflow.ellipsis,),
                  ),
                  Icon(Icons.mic, color: Colors.grey,)
                ],
              ),
      
      
          ))
        ],
      ),
    );
  }
}