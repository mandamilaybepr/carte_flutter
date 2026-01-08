import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CartePage(),
    );
  }
}

class CartePage extends StatefulWidget {
  @override
  _CartePageState createState() => _CartePageState();
}

class _CartePageState extends State<CartePage> {
  
  List<String> cartes = [
    "AS_carreau",
    "2_carreau",
    "3_carreau",
    "4_carreau",
    "5_carreau",
    "6_carreau",
    "7_carreau",
    "8_carreau",
  ];

 
  List<String> familles = ["carreau", "coeur", "pique", "trefle"];

 
  List<int> positions = [0, 1, 2, 5, 8, 7, 6, 3];

  void _rotateCards() {
    setState(() {
      String last = cartes.last;
      for (int i = cartes.length - 1; i > 0; i--) {
        cartes[i] = cartes[i - 1];
      }
      cartes[0] = last;
    });
  }

  void _changeFamily(int posIndex) {
    setState(() {
      String carte = cartes[posIndex]; // ex: "AS_carreau"
      List<String> parts = carte.split("_");
      String valeur = parts[0];
      String famille = parts[1];

     
      int idx = familles.indexOf(famille);
      String nouvelleFamille = familles[(idx + 1) % familles.length];

     
      cartes[posIndex] = "${valeur}_${nouvelleFamille}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cartes dynamiques")),
      body: GridView.count(
        crossAxisCount: 3,
        mainAxisSpacing: 30.0,
        children: List.generate(9, (index) {
          if (index == 4) {
           
            return Center(
              child: ElevatedButton(
                onPressed: _rotateCards,
                child: Text("Tourner"),
              ),
            );
          } else {
            int posIndex = positions.indexOf(index);
            if (posIndex != -1) {
              return GestureDetector(
                onTap: () => _changeFamily(posIndex),
                child: Image.asset(
                  "assets/images/${cartes[posIndex]}.png",
                  fit: BoxFit.contain,
                ),
              );
            } else {
              return Container(color: Colors.grey[200]);
            }
          }
        }),
      ),
    );
  }
}