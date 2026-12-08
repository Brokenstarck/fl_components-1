import 'package:flutter/material.dart';

class CustomCardTipo3 extends StatelessWidget {
  final String nombre;
  final String actividades;

  const CustomCardTipo3({
    super.key,
    required this.nombre,
    required this.actividades,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 5,
      child: Stack(
        children: [
          FadeInImage(
            image:  AssetImage('assets/images/logo.png'),
            placeholder: AssetImage('assets/images/logo.png'),
            width: double.infinity,
            height: 180,
            fit: BoxFit.cover,
          ),

          Positioned(
            top: 10,
            left: 10,
            child: Container(
              color: const Color.fromARGB(255, 0, 25, 46),
              padding: EdgeInsets.all(5),
              child: Text(
                nombre,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15
                ),
              ),
            ),
          ),

          Positioned(
            top: 45,
            left: 10,
            child: Container(
              color: Color.fromARGB(255, 238, 238, 238),
              padding: EdgeInsets.all(5),
              child: Text(
                actividades,
                style: TextStyle(
                  color: const Color.fromARGB(255, 5, 0, 27),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}