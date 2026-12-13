
import 'package:flutter/material.dart';
import '../models/emission.dart';


// widgetr permettant d'afficher les infos d'une emission 
class CarteEmission extends StatelessWidget {
  final Emission emission;
  final VoidCallback onTap;

  // recoit les donnee de l'emission 
  const CarteEmission({
    super.key,
    required this.emission,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // carte interactive permettant d'ouvrir les details d'uen emission 
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.all(8),
        child: Column(

          // Organisation verticale des éléments de la carte.
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Affichage de l'image avec coins arrondis et les infos 
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Hero(
                tag: emission.id,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Image.asset(
                    emission.image,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    emission.nom,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    emission.chaine,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
