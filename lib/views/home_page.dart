import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'grille_emissions.dart';
import 'detail_page.dart';


// Page principale de l'application utilisant un état pour gérer les interactions

class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({
    super.key,
    required this.controller,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

// Variables utilisées pour gérer la recherche et la navigation entre les pages

class _HomePageState extends State<HomePage> {
  final TextEditingController rechercheController =
      TextEditingController();

  String recherche = '';
  bool rechercheActive = false;
  int selectedIndex = 0;

// Libération des ressources du champ de recherche lorsque la page est détruite
  @override
  void dispose() {
    rechercheController.dispose();
    super.dispose();
  }

// Ouverture de la page de détails avec les informations de l'émission et ses diffusions
  void ouvrirDetails(Emission emission) {
    final emissionSelectionnee =
        widget.controller.onEmissionSelected(emission);

    final diffusions = widget.controller.genererDiffusions();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(
          emission: emissionSelectionnee,
          controller: widget.controller,
          diffusions: diffusions,
        ),
      ),
    );
  }


// Construction  générale de la page d'accueil.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Affichage du champ de recherche et mise à jour du texte saisi par l'utilisateur
      appBar: AppBar(
        title: rechercheActive
            ? TextField(
                controller: rechercheController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Rechercher une émission...',
                  border: InputBorder.none,
                ),
                onChanged: (valeur) {
                  setState(() {
                    recherche = valeur;
                  });
                },
              )
            : const Text('Vos émissions en streaming'),
        actions: [
          IconButton(
            icon: Icon(
              rechercheActive ? Icons.close : Icons.search,
            ),
            onPressed: () {
              setState(() {
                rechercheActive = !rechercheActive;

                if (!rechercheActive) {
                  recherche = '';
                  rechercheController.clear();
                }
              });
            },
          ),
        ],
      ),

      body: selectedIndex == 2
          ? const Center(
              child: Text('Page Profil'),
            )
          : AnimatedBuilder(
              animation: widget.controller,
              builder: (context, child) {
                final emissions =
                    widget.controller.getEmissions(recherche);

                return GrilleEmissions(
                  emissions: emissions,
                  onEmissionTap: ouvrirDetails,
                );
              },
            ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;

            if (index == 1) {
              rechercheActive = true;
            } else if (index == 0) {
              rechercheActive = false;
              recherche = '';
              rechercheController.clear();
            }
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}