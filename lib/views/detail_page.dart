import 'package:flutter/material.dart';

import '../models/emission.dart';
import '../models/diffusion.dart';
import '../controllers/emission_controller.dart';
// recupe les infso 
class DetailPage extends StatelessWidget {
  final Emission emission;
  final EmissionController controller;
  final List<Diffusion> diffusions;


//recpoit l'emisssion selectionner 
  const DetailPage({
    super.key,
    required this.emission,
    required this.controller,
    required this.diffusions,
  });
// construction de l'interface 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bar superieur 
      appBar: AppBar(title: Text(emission.nom)
      ),
      // Organisation verticale du contenu avec défilement lorsque nécessaire
      body :SingleChildScrollView(
        child: Column (
          crossAxisAlignment:CrossAxisAlignment.start,
          children:[

            // Affichage de l'image de l'émission avec une animation de transition Hero
            Hero(
              tag:emission.id,
              child: Image.asset(
                emission.image,
                width:double.infinity,
                height:250,
                fit :BoxFit.cover,
              ),
            ),
            // affichage du nom de lemission avec gestion des favoris  
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          emission.nom,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      AnimatedBuilder(
                        animation: controller,
                        builder: (context, child) {
                          final estFavori =
                              controller.estFavori(emission.id);

                          return IconButton(
                            icon: Icon(
                              estFavori
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                              size: 28,
                            ),
                            onPressed: () {
                              controller.inverserFavori(emission.id);
                            },
                          );
                        },
                      ),
                    ],
                  ),
              //
              const SizedBox(height: 8),

              Text(
                emission.chaine,
                style: const TextStyle(
                  fontSize: 16,
                  color :Colors.grey,
                  
                ),
              ),
              // affiche le nom de la chaine et les infos des diffusions
              const SizedBox(height: 24),
                Text(
                  'Dernieres diffusions',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              


              const SizedBox(height: 12),
              ...diffusions.map((diffusion) {
                return Card(
                  // Parcours de la liste des diffusions pour afficher chacune dans une carte.
                  child: ListTile(
                  leading: IconButton(
                    icon: const Icon(
                      Icons.volume_up,
                      color:Colors.amber,
                      size:28,
                    ),
                    onPressed: () {},
                  ),

                  title: Text(
                    'Diffusion ${diffusion.numero}',
                  ),

                  subtitle:Text (
                    'Date: ${diffusion.date.day}/'
                    '${diffusion.date.month}/'
                    '${diffusion.date.year}\n'
                    'Durée: ${diffusion.duree.inMinutes} min',
                  ),
                  
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.play_circle_fill,
                      color: Colors.amber,
                      size: 32,
                    ),
                    onPressed: () {},
                  ),
                ),
          
                );
              }),
              ],
            ),
            ),

          ],
        ),
      ),
    );
  }
}