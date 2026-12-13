
import 'dart:math';
import 'package:flutter/material.dart';
import 'favoris.dart';

/*
 ce widget represnte la page de l'album , il affiche unne image de l'emission , le titre ,la radio , et les rediffusions et un bouton de favori 
*/
class AlbumStreaming extends StatefulWidget {
  // Informations reçues depuis la carte de l'émission.
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  // Creation de l'état 
  @override
  State<AlbumStreaming> createState() => _AlbumStreamingState();
}

class _AlbumStreamingState extends State<AlbumStreaming> {
  // Liste des noms pour les diffusions.
  final List<String> nomsDiffusions = [
    'Émission du matin',
    'Le grand débat',
    'Actualités du jour',
    'La parole aux citoyens',
    'Le rendez-vous culturel',
  ];

  // Liste qui contiendra les diffusions générées
  late final List<Map<String, String>> diffusions;

  @override
  void initState() {
    super.initState();
    genererDiffusions();
  }

  // Génère cinq diffusions avec des dates et des durées aléatoires
  void genererDiffusions() {
    final random = Random();

    diffusions = List.generate(5, (index) {
      // Choisit une date  entre aujourd'hui et les 29 derniers jours
      final date = DateTime.now().subtract(
        Duration(days: random.nextInt(30)),
      );

      // Formatage  la date 
      final dateFormatee =
          '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';

      // Génère une durée aléatoire en minutes.
      final duree = 15 + random.nextInt(106);

      // Convertit les minutes en heures et minutes.
      final heures = duree ~/ 60;
      final minutes = duree % 60;

      // Formate la durée pour l'affichage.
      final dureeFormatee = heures > 0
          ? '${heures}h${minutes.toString().padLeft(2, '0')}'
          : '$minutes min';

      return {
        'nom': nomsDiffusions[index],
        'date': dateFormatee,
        'duree': dureeFormatee,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Permet à l'image de passer derrière la barre supérieur
      extendBodyBehindAppBar: true,

      // Barre supérieure transparente avec le bouton retour et le favori
      appBar: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.35),
        elevation: 0,
        foregroundColor: Colors.white,
        actions: [
          BoutonLike(tagStream: widget.tagStream),
          const SizedBox(width: 10),
        ],
      ),

      // Liste verticale permettant 
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Zone contenant l'image et le titre de l'émission
          Stack(
            children: [
              Hero(
                tag: widget.tagStream,
                child: Image.asset(
                  widget.imageStream,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 35, 20, 10),

                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.65),
                      ],
                    ),
                  ),

                  child: Text(
                    widget.NomStream,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Partie contenant la chaîne radio et les diffusions
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nom de la chaine radio
                Text(
                  widget.ChaineRadio,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 25),

                // Titre de la section des diffusions
                const Text(
                  'Dernières diffusions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                // Affiche toutes les diffusions générées
                ...diffusions.map((item) {
                  return diffusion(
                    item['nom']!,
                    item['date']!,
                    item['duree']!,
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Construit une carte représentant une diffusion
  Widget diffusion(String nom, String date, String duree) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade200),
      ),

      child: ListTile(
        leading: IconButton(
          onPressed: () {
            // action 
          }, 
          icon:const Icon (
            Icons.volume_up_outlined,
            color: Colors.amber,
          ),
        ),

        title: Text(nom),

        subtitle: Text('$date • $duree'),

        trailing: const Icon(
          Icons.play_circle_outline,
          color: Colors.amber,
          size: 28,
        ),
      ),
    );
  }
}


// Bouton permettant d'ajouter ou de retirer une émission des favoris.
class BoutonLike extends StatelessWidget {
  final String tagStream;

  const BoutonLike({
    super.key,
    required this.tagStream,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Set<String>>(
      valueListenable: favoris,
      builder: (context, listeFavoris, child) {
        // Vérifie si cette émission est déjà dans les favoris
        final aime = listeFavoris.contains(tagStream);

        return IconButton(
          onPressed: () {
            inverserFavori(tagStream);
          },
          icon: Icon(
            aime ? Icons.favorite : Icons.favorite_border,
            color: aime ? Colors.red : Colors.white,
          ),
          tooltip: aime ? 'Retirer des favoris' : 'Ajouter aux favoris',
        );
      },
    );
  }
}
