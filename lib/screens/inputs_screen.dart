import 'package:flutter/material.dart';

class InputsScreen extends StatelessWidget {
   
  const InputsScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Formularios: Inputs'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
         child: Column(
          children: [
            TextFormField(
              autofocus: true,
              //initialValue: 'Jason Duval',
              textCapitalization: TextCapitalization.words,
              onChanged: (value) {
                print('value: $value');
              },
              validator: (value) {
                if(value!.length < 3)
                  return 'Mínimo 3 caracteres';
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
            )
          ],
         )
      ),
    );
  }
}