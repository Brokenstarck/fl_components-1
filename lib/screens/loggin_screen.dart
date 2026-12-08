import 'package:flutter/material.dart';
import 'package:fl_components/theme/app_theme.dart';
import 'package:fl_components/widgets/widgets.dart';
import 'package:fl_components/screens/screens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        title: Image.asset('assets/images/logo.png', height: 50),
        centerTitle: true,
        backgroundColor: AppTheme.secondary,
      ),
      body:Column(
        children: [
          
          Text('Hola le damos la bienvenida a Iberia',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppTheme.secondary,
            fontSize: 34, 
            fontWeight: FontWeight.bold
            )
            ),
          SizedBox(height: 25,),
          Text('iniciar sesión', style: TextStyle(color: AppTheme.primary, fontSize: 20, fontWeight: FontWeight.bold)),
           Container(
            padding: EdgeInsets.all(AppTheme.padding),
            margin: EdgeInsets.all(AppTheme.padding),
            decoration: BoxDecoration(
              color: Colors.white,
              
            ),
          
            child: Column(
              children: [
                
                CustomTextFormField(
                  formProperty: 'email',
                  formValues: {},
                  hintText: 'Email o Número de Iberia Club',
                  
                  keyboardType: TextInputType.emailAddress,
                ),
                CustomTextFormField(
                  formProperty: 'password',
                  formValues: {},
                  labelText: 'Contraseña',
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                  onPressed:null
                  // Acción de iniciar sesión
                  ,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  child: Text('Iniciar sesión'),
                  ),
                ),
                  
                
                TextButton(
                  onPressed:null,
                  child: Text('¿Ha olvidado su contraseña?'),
                ),
              ]
            ),
           ),
           Row(
            mainAxisAlignment: MainAxisAlignment.center,
             children: [
               TextButton(
                onPressed:(){
                  
                },
                child: Text('Continuar como invitado'),
                style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                ),
                ),Icon(Icons.arrow_circle_right, color: Colors.white,)
             ],
           ),
           Container(
            padding: EdgeInsets.all(AppTheme.padding),
            margin: EdgeInsets.all(AppTheme.padding),
            decoration: BoxDecoration(
              color: Colors.white,
            ),

            child: Column(
              children: [
                Icon(Icons.person,color: AppTheme.primary,),
                Text(
                    '¿Quieres disfrutar de las ventajas de pertenecer a Iberia?',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.primaryText,fontSize: 16,),
                    ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        TextButton(
                          onPressed:() {
                          Navigator.push(
                            context,
                          MaterialPageRoute(
                          builder: (context) => RegisterScreen(),
                            ),
                          );
                          },
                          child: Text('Regístrate'),
                          ),
                        Icon(Icons.arrow_forward,color: AppTheme.primary,)
                      ],
                    ),
                  ],
                ),
              ]
             
            ),
           )

        ],
      ),
    );
  }
}
