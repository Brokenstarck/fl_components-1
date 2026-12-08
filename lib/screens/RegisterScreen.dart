import 'package:flutter/material.dart';
import 'package:fl_components/widgets/widgets.dart';

//import 'package:iberia/screens/screens.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool mayorEdad = false;
  bool aceptaCondiciones = false;
  bool aceptaTerminos = false;
  final Map<String, String> formValues = {
    'email': '',
    'password': '',
    'nombre': '',
    'primerapellido': '',
    'segundoapellido': '',
  };
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(
              'IBERIA',
              style: TextStyle(
                color: Colors.red,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Image.asset('assets/images/logo.png', height: 50),
            SizedBox(width: 10),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextFormField(
                hintText: 'Correo electronico',
                formProperty: 'email',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              Divider(),
              CustomTextFormField(
                hintText: 'Contraseña',
                formProperty: 'password',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              Divider(),
              CustomTextFormField(
                hintText: 'Nombre',
                formProperty: 'nombre',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              Divider(),
              CustomTextFormField(
                hintText: 'Primer apellido',
                formProperty: 'primerapellido',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              Divider(),
              CustomTextFormField(
                hintText: 'Segundo apellido (opcional)',
                formProperty: 'segundoapellido',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Soy mayor de 18 años'),
                  Switch(
                    value: mayorEdad,
                    onChanged: (value) {
                      setState(() {
                        mayorEdad = value;
                      });
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Acepto los términos y condiciones'),
                  Switch(
                    value: aceptaCondiciones,
                    onChanged: (value) {
                      setState(() {
                        aceptaCondiciones = value;
                      });
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Consentimiento de utilizacion de datos'),
                  Switch(
                    value: aceptaTerminos,
                    onChanged: (value) {
                      setState(() {
                        aceptaTerminos = value;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  onPressed: () {
                    // Aquí mantenemos tu validación
                  },
                  child: Text('Regístrate en Iberia Club'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
