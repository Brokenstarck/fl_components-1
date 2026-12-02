import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {

  final String? hintText;
  final String? labelText;
  final String? helperText;
  final IconData? suffixIcon;
  final IconData? icon;
  
  const CustomTextFormField({
    Key? key, this.hintText, this.labelText, this.helperText, this.suffixIcon, this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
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
      ),
    );
  }
}