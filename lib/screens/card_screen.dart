import 'package:fl_components/theme/app_theme.dart';
import 'package:fl_components/widgets/widgets.dart';
import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tarjetas (cards)')),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          SizedBox(height: 10),
          CustomCardTipo2(imageUrl: 'https://i.redd.it/s2qbjo13ju1d1.jpg'),
          SizedBox(height: 10),
          CustomCardTipo2(
            nombre: 'Perro salchicha',
            imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/f/f4/MiniDachshund1_wb.jpg',
          ),
          SizedBox(height: 10),
          CustomCardTipo2(
            nombre: 'Pastor Alemán',
            imageUrl: 'https://www.terranea.es/assets/images/razas/pastor_aleman2.jpg',
          ),
          SizedBox(height: 10),
          CustomCardTipo2(
            nombre: 'Golden Retriever',
            imageUrl: 'https://misanimales.com/wp-content/uploads/2021/07/golden-retriever-valla-768x576.jpg',
          ),
          SizedBox(height: 10),
          CustomCardTipo2(
            nombre: 'Bulldog',
            imageUrl: 'https://content.elmueble.com/medio/2023/06/12/bulldog-ingles_f38c66c6_230612200058_1000x667.jpg',
          ),
        ],
      ),
    );
  }
}
