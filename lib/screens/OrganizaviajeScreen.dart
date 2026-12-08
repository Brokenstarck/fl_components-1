import 'package:fl_components/widgets/custom_card_tipo_3.dart';
import 'package:flutter/material.dart';
import 'package:fl_components/widgets/widgets.dart';

class Organizaviajescreen extends StatelessWidget {
  const Organizaviajescreen({Key? key}) : super(key: key);

  @override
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
          ],
        ),
      ),
      body: Container(
        color: Colors.grey[100],
        padding: EdgeInsets.all(10),
        child: GridView(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          children: [
            CustomCardTipo1(
              icon: Icons.chat_bubble_outline_rounded,
              titulo: 'Prensa Digital',
              descripcion: 'Tus periódicos y revistas favoritas',
            ),
            CustomCardTipo1(
              icon: Icons.chat_bubble,
              titulo: 'iBot',
              descripcion: 'Tu asistente virtual, ¿en qué puedo ayudarte?',
            ),
            CustomCardTipo1(
              icon: Icons.bed,
              titulo: 'Hoteles',
              descripcion: 'Desplázate con total libertad',
            ),
            CustomCardTipo1(
              icon: Icons.car_rental,
              titulo: 'Coches',
              descripcion: 'Desplázate con total libertad',
            ),
            CustomCardTipo1(
              icon: Icons.airplane_ticket,
              titulo: 'Tarjetas de embarque',
              descripcion: 'Todas sus tarjetas en un solo lugar',
            ),
            CustomCardTipo1(
              icon: Icons.badge_rounded,
              titulo: 'BoB',
              descripcion: 'Recogida de equipaje a domicilio',
            ),
          ],
        ),
      ),
    );
  }
}
