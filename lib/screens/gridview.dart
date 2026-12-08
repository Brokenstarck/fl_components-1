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
              'Hola',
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
              titulo: 'titulo1',
              descripcion: 'descripcion',
            ),
            CustomCardTipo1(
              icon: Icons.chat_bubble,
              titulo: 'titulo2',
              descripcion: 'descripcion',
            ),
            CustomCardTipo1(
              icon: Icons.bed,
              titulo: 'titulo3',
              descripcion: 'descripcion',
            ),
            CustomCardTipo1(
              icon: Icons.car_rental,
              titulo: 'titulo4',
              descripcion: 'descripcion',
            ),
            CustomCardTipo1(
              icon: Icons.airplane_ticket,
              titulo: 'titulo4',
              descripcion: 'descripcion',
            ),
            CustomCardTipo1(
              icon: Icons.badge_rounded,
              titulo: 'titulo',
              descripcion: 'descripcion',
            ),
          ],
        ),
      ),
    );
  }
}
