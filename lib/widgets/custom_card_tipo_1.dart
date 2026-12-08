import 'package:fl_components/theme/app_theme.dart';
import 'package:flutter/material.dart';
class CustomCardTipo1 extends StatelessWidget {

  final IconData icon;
  final String titulo;
  final String descripcion;

  const CustomCardTipo1({
    super.key,
    required this.icon,
    required this.titulo,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
            Icon(icon),
            Text(titulo, textAlign: TextAlign.center),
            Text(descripcion, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}