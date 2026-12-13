# Application de streaming – Architecture MVC

## 1. Présentation du projet

Cette application Flutter permet de consulter des émissions de streaming et d'accéder à leurs informations détaillées.

Elle a été développée en utilisant l'architecture **MVC (Model – View – Controller)** afin de séparer les données, l'interface graphique et la logique de traitement.

## 2. Fonctionnalités

- Affichage des émissions sous forme de grille responsive.
- Recherche d'émissions par nom ou par chaîne.
- Consultation des détails d'une émission.
- Affichage des dernières diffusions avec leurs dates et durées.
- Ajout et retrait des émissions des favoris.
- Navigation entre Accueil, Recherche et Profil.
- Animation Hero entre la carte d'une émission et sa page de détails.

 les boutons de volume et de lecture sont présents dans l'interface, mais leurs fonctionnalités audio ne sont pas encore implémentées.

## 3. Architecture du projet

Le projet est organisé selon trois parties principales :

### Model (Modèle)

Le modèle représente les données utilisées dans l'application.

- `emission.dart` : définit les informations d'une émission (identifiant, nom, chaîne et image).
- `diffusion.dart` : définit les informations d'une diffusion (numéro, date et durée).

### View (Vue)

La vue est responsable de l'affichage et des interactions avec l'utilisateur.

- `home_page.dart` : affiche la page principale, gère la recherche et la navigation.
- `grille_emissions.dart` : affiche les émissions sous forme de grille responsive.
- `carte_emission.dart` : affiche une émission sous forme de carte.
- `detail_page.dart` : affiche les détails d'une émission et ses diffusions.

### Controller (Contrôleur)

Le contrôleur assure la gestion des données et des traitements.

- `emission_controller.dart` : charge les émissions, effectue la recherche, gère les favoris, traite la sélection d'une émission et génère les diffusions.

## 4. Technologies utilisées

- Flutter
- Dart
- Package `responsive_grid`
- Architecture MVC

## 5 Installation et lancement

1. Ouvrir le dossier du projet dans un terminal.
2. Installer les dépendances :

```bash
flutter pub get
```

3. Lancer l'application :

```bash
flutter run
```

## 6. Principe de fonctionnement du MVC

Le contrôleur récupère et traite les données des modèles. Les vues utilisent ces données pour construire l'interface et transmettre les interactions de l'utilisateur au contrôleur.

Cette organisation permet de séparer les responsabilités et de faciliter la maintenance et l'évolution de l'application.

