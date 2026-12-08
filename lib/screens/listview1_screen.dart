import 'package:flutter/material.dart';
import 'package:fl_components/screens/screens.dart';
import 'package:fl_components/widgets/widgets.dart';

class ListviewScreen extends StatelessWidget {
  const ListviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text('Bienvenido/a'), Icon(Icons.person_2_rounded)],
        ),
      ),
      body: Card(
        child: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.hotel),
              title: Text('RESERVAS'),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => CustomAlertDialog(
                    title: 'Aviso',
                    content: 'El sistema de reservas está deshabilitado en estos momentos.',
                    image: 'assets/images/logo.png',
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.card_membership),
              title: Text('ORGANIZA TU VIAJE'),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.museum),
              title: Text('ESPACIOS CULTURALES'),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
