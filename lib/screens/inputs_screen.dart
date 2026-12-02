import 'package:fl_components/widgets/widgets.dart';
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
         child: Form(
           child: Column(
            children: [
              CustomTextFormField(
                hintText: 'Nombre',
                labelText: 'Nombre de usuario',
                helperText: 'Solo letras',
                suffixIcon: Icons.people_outline,
                icon: Icons.person_2_outlined,
              ),
              SizedBox(height: 25),
              CustomTextFormField(
                hintText: 'Apellidos',
                labelText: 'Apellidos de usuario',
                icon: Icons.person_4_sharp,
              ),
              SizedBox(height: 25),
              CustomTextFormField(
                hintText: 'E-Mail',
                labelText: 'E-Mail de usuario',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 25),
              CustomTextFormField(
                hintText: 'Contraseña',
                labelText: 'Contraseña de usuario',
                icon: Icons.lock,
                obscureText: true,
              ),
              
              SizedBox(height: 50),
              ElevatedButton(
                onPressed: (){
           
                }, 
                child: SizedBox(
                  width: double.infinity,
                  child: Center(child: Text('Enviar'))
                )
              )
            ],
           ),
         )
      ),
    );
  }
}

