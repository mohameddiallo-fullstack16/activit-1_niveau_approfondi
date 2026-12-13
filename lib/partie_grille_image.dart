import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';
import 'identification_streaming.dart';

/* Partie de l'application qui affiche une grille d'images représentant les émissions de streaming, chaque image est cliquable et mene à la page de l'album correspondant
*/

//affiche la grille d'images contenant les emissions 
class PartieGrilleImage extends StatelessWidget {
  final String recherche;
  const PartieGrilleImage({super.key, this.recherche = '',});


  @override
  Widget build(BuildContext context) {
    final emissions =[
      {
        
        'tagStream': 'Documentaire',
        'imageStream': 'assets/images/documentaire.jpg',
        'NomStream': 'Le monde animal',
        'ChaineRadio': 'Radio Niger',
      },
      {
        'tagStream': 'football',
        'imageStream': 'assets/images/football.jpg',
        'NomStream': 'Football en direct',
        'ChaineRadio': 'Télé Sahel',
      },
      {
        'tagStream': 'news',
        'imageStream': 'assets/images/news.jpg',
        'NomStream': 'Les actualités',
        'ChaineRadio': 'Radio Anfani',
      }
    ];

    final resultats = emissions.where((emission) {
      final texteRecherche = recherche.trim().toLowerCase();

      final nomStream = emission['NomStream']!.toLowerCase();
      final chaineRadio = emission['ChaineRadio']!.toLowerCase();

      return nomStream.contains(texteRecherche) || chaineRadio.contains(texteRecherche);
    }).toList();

      // message affiché lorsqu'aucune émission ne correspond
      if (resultats.isEmpty) {
        return const Center(
          child: Text(
            'Aucune émission trouvée.',
            style: TextStyle(fontSize: 16),
          ),
        );
      }


    // affichage des résultats dans la grille.
    return ResponsiveGridList(
      desiredItemWidth: 150,
      minSpacing: 15,
      children: resultats.map((emission) {
        return IdentificationStreaming(
          tagStream: emission['tagStream']!,
          imageStream: emission['imageStream']!,
          NomStream: emission['NomStream']!,
          ChaineRadio: emission['ChaineRadio']!,
        );
      }).toList(),
    );

    
  }
}
