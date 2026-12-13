import 'dart:math';
import 'package:flutter/foundation.dart';

import '../models/emission.dart';
import '../models/diffusion.dart';

class EmissionController extends ChangeNotifier {
  final List<Emission> _emissions = [];

  final Set<String> _favoris = {};
// initialie les emissions 
  EmissionController() {
    loadEmissions();
  }

// consztruit la liste des emissions 
  void loadEmissions() {
    _emissions.clear();
    _emissions.addAll([
      const Emission(
        id:'documentaire',
        nom: 'Le monde animal',
        chaine:'Radio Niger',
        image: 'assets/images/documentaire.jpg',
      ),
      const Emission(
        id:'football',
        nom: 'Le match en direct',
        chaine:'telé Sahel',
        image: 'assets/images/football.jpg',
      ),
      const Emission(
        id:'news',
        nom: 'Les actualités',
        chaine:'Radio Anfani',
        image: 'assets/images/news.jpg',
      ),

    ]);
    notifyListeners();
  }
  // retourne la liste des émissions

  List<Emission> getEmissions([String recherche = '' , ]) {
    final texte = recherche.trim().toLowerCase();

    return _emissions.where((emission) {
      return emission.nom.toLowerCase().contains(texte) ||
        emission.chaine.toLowerCase().contains(texte);
    }).toList();
  }

  Emission onEmissionSelected(Emission emission) {
    return emission;
  }

  // verifie si une émission est dans les favoris
  bool estFavori(String id) {
    return _favoris.contains(id);
  }

  // ajoute ou retire une émission des favoris
  void inverserFavori(String id) {
    if (_favoris.contains(id)) {
      _favoris.remove(id);
    } else {
      _favoris.add(id);
    }
    notifyListeners();
  }

  // generations des diffusions 
  List<Diffusion> genererDiffusions() {
    final hasard = Random();
    final maintenant = DateTime.now();

    return List.generate(5, (index) {

      return Diffusion(
        numero:index +1,
        date: maintenant.subtract(Duration(days: hasard.nextInt(30))),
        duree : Duration(minutes:15 + hasard.nextInt(106)),
      );

    });
  }
}