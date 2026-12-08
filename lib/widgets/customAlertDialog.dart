import 'package:flutter/material.dart';


class CustomAlertDialog extends StatelessWidget {

  final String title;
  final String content;
  final String image;

  const CustomAlertDialog({
    super.key,
    required this.title,
    required this.content,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(content),
          SizedBox( height: 45,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text('Alerta',textAlign: TextAlign.center,style: TextStyle(
            
            fontSize: 34, 
            fontWeight: FontWeight.bold, ),),
            Image.asset(image, height: 25, )
          ],)
          
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Aceptar'),
        ),
      ],
    );
  }
}