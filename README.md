# App1_Test_Dart

Petite application console en Dart, écrite pour pratiquer les classes, l'héritage, les `Map` et l'appel d'une API.

## Contenu

- Création d'objets `Etudiant` par arguments nommés ou depuis une `Map` (`Etudiant.fromMap`)
- Conversion de la note (sur 20) en pourcentage
- Héritage : `Enseignant` étend la classe abstraite `Personne`
- Appel HTTP à [JSONPlaceholder](https://jsonplaceholder.typicode.com/users) et affichage des utilisateurs

## Structure

```
bin/
  app1.dart            Point d'entrée
lib/
  models/
    personne.dart      Classe abstraite
    enseignant.dart    Hérite de Personne
    etudiant.dart      Étudiant et calcul du pourcentage
  services/
    api_services.dart  Requêtes HTTP
pubspec.yaml
```

## Prérequis

- SDK Dart 3.x
- Une connexion Internet pour l'appel API

## Lancer le projet

```bash
git clone https://github.com/mbacke1122/App1_Test_Dart.git
cd App1_Test_Dart
dart pub get
dart run bin/app1.dart
```
