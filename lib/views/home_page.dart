import 'package:flutter/material.dart';
import '../controllers/emission_controller.dart';
import 'grille_emissions.dart';
import 'detail_page.dart';
import '../models/emission.dart';

//Page d'accueil, utilise le contrôleur pour les données
class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _indexSelectionne = 0;

  // Callback transmis à la grille : navigation vers détail
  void _onEmissionSelectionnee(Emission emission) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(
          emission: emission,
          diffusions: widget.controller.genererDiffusions(emission),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: const Icon(Icons.search, color: Colors.white),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.menu, color: Colors.white),
          ),
        ],
      ),
      body: Center(
        // La vue reçoit les données du contrôleur via paramètres
        child: GrilleEmissions(
          emissions: widget.controller.getEmissions(),
          onTap: _onEmissionSelectionnee,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexSelectionne,
        onTap: (i) => setState(() => _indexSelectionne = i),
        selectedItemColor: Colors.amber,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}