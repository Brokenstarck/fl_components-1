import 'package:flutter/material.dart';

class AvatarScreen extends StatelessWidget {
   
  const AvatarScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Avatar'),
        actions:[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              child: Text('PB'),
            ),
          )
        ]
      ),
      body: Center(
         child: CircleAvatar(
          maxRadius: 150,
          backgroundImage: NetworkImage('https://i.blogs.es/9000b8/grand-theft-auto-vi/1200_800.jpeg'),
         ),
      ),
    );
  }
}