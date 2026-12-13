
import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/home_page.dart';


// creation du controleur et lancement de l'appli

void main() {
  final controller = EmissionController();

  runApp(
    MonApplication(controller: controller),
  );
}

//classe configurant  l'appli et le controleur 
class MonApplication extends StatelessWidget {
  final EmissionController controller;



  const MonApplication({
    super.key,
    required this.controller,
  });

  //consturction de l'interface principale 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Streaming App',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 184, 183, 180),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.amber,
          foregroundColor: Colors.black,
          elevation: 2,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedItemColor: Color.fromARGB(255, 95, 95, 93),
          unselectedItemColor: Colors.grey,
        ),
      ),

      // Affichage de la page d'accueil avec le contrôleur partagé.
      home: HomePage(
        controller: controller,
      ),
    );
  }
}
 