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
              //initialValue: 'Nombre',
              textCapitalization: TextCapitalization.words,
              onChanged: (value) {
                print('value: $value');
              },
              validator: (value) {
                if(value!.length < 3)
                  return 'Mínimo 3 caracteres';
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                hintText: 'Introduzca su nombre',
                labelText: 'Nombre',
                helperText: 'Solo letras',
                suffixIcon: Icon(Icons.people_outline),
                //prefixIcon: Icon(Icons.person_outline),
                icon: Icon(Icons.person_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  )
                )
              ),
            )
          ],
         )
      ),
    );
  }
}