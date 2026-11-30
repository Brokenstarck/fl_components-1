import 'package:fl_components/theme/app_theme.dart';
import 'package:fl_components/widgets/widgets.dart';
import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
   
  const CardScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tarjetas (cards)'),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric( horizontal: 20, vertical: 10),
        children: [
          CustomCardTipo1(),
          SizedBox(height: 10,),
          CustomCardTipo2(imageUrl: 'https://i.redd.it/s2qbjo13ju1d1.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/f/f4/MiniDachshund1_wb.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(imageUrl: 'https://es.wikipedia.org/wiki/Pastor_alem%C3%A1n#/media/Archivo:Cane_da_pastore_tedesco_adulto.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(imageUrl: 'https://es.wikipedia.org/wiki/Golden_retriever#/media/Archivo:Golden_Retriever_Carlos_(10581910556).jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(imageUrl: 'https://es.wikipedia.org/wiki/Bulldog#/media/Archivo:Racib%C3%B3rz_2007_082.jpg',),
        ],
      )
    );
  }
}

