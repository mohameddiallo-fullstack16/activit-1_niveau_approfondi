import 'package:flutter/material.dart';

// liste cnetraliser de streaming favoris
final ValueNotifier<Set<String>> favoris = ValueNotifier<Set<String>>({});

// ajoute retire une emission de sfavoris 

void inverserFavori(String tag ) {
  final nouveauxFavoris = Set<String>.from(favoris.value);
  if (nouveauxFavoris.contains(tag)) {
    nouveauxFavoris.remove(tag);
  } else {
    nouveauxFavoris.add(tag);
  }
  favoris.value = nouveauxFavoris;
}
