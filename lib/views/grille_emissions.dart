import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

// Widget chargé d'afficher la liste des émissions dans une grille.
// Il reçoit les émissions et une fonction appelée lors d'une sélection.

import '../models/emission.dart';
import 'carte_emission.dart';


class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final ValueChanged<Emission> onEmissionTap;

//recoit la lsite des emission 
  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onEmissionTap,
  });

// Construction de l'interface de la grille des émissions
  @override
  Widget build(BuildContext context) {
    if (emissions.isEmpty) {
      return const Center(
        child: Text('Aucune émission trouvée.'),
      );
    }
// Création d'une grille responsive en adaptant les carte a l'ecran 
    return ResponsiveGridList(
      desiredItemWidth: 150,
      minSpacing: 15,
      children: emissions.map((emission) {
        return CarteEmission(
          emission: emission,
          onTap: () => onEmissionTap(emission),
        );
      }).toList(),
    );
  }
}