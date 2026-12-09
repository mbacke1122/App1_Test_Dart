// app1.dart — mon test du chapitre (vidéo partie 2)
// pas encore propre, je reprendrai ça plus tard

import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiant.dart';
import 'package:app1/services/api_services.dart';

// main doit être async à cause de l'appel réseau plus bas
Future<void> main() async {
  print('Salut le monde');
  print('-' * 100);

  // const : la valeur est fixée tout de suite
  const annee = 2026;
  print("L'année est $annee");
  print('-' * 100);

  // le prof a dit que les args nommés sont la norme en Flutter, je pars là-dessus
  final e1 = Etudiant(
    matricule: 2044,
    prenom: 'Ibrahima',
    nom: 'Ndiaye',
    note: 18.4,
  );
  e1.calculerMoyenne(); // remplit _moyenne, lue ensuite via le getter moyenne
  print(e1); // toString() appelé implicitement

  print('-' * 100);

  // objet construit à partir d'un Map
  final Map<String, dynamic> donneesEtudiant = {
    'prenom': 'Abdou',
    'nom': 'Razak',
    'matricule': 5600,
    'note': 18.75,
  };
  final e2 = Etudiant.fromMap(donneesEtudiant);
  print(e2);

  print('-' * 100);

  // liste d'étudiants : une List<Map<String, dynamic>
  final List<Map<String, dynamic>> listeEtudiants = [
    {'prenom': 'Ibrahima', 'nom': 'Ndiaye', 'matricule': 2044, 'note': 18.4},
    {'prenom': 'Fatima', 'nom': 'Diallo', 'matricule': 2045, 'note': 15},
  ];
  for (final e in listeEtudiants) {
    print(Etudiant.fromMap(e));
  }

  print('-' * 100);

  // test de l'héritage avec Enseignant
  final prof = Enseignant('Mustapha', 'Diop', 3001, 'Réseaux');
  print(prof);

  print('-' * 100);

  print('Appel API pour récupérer des utilisateurs (jsonplaceholder)');
  print('\n');
  // appel API (jsonplaceholder, c'est pour tester)
  final resultat = await ApiServices.getData(
    'https://jsonplaceholder.typicode.com/users',
  );

  // si ça a planté, getData renvoie null, donc je check
  if (resultat != null) {
    final List<Map<String, dynamic>> utilisateurs =
        List<Map<String, dynamic>>.from(resultat);

    for (final u in utilisateurs) {
      print('${u['name']} | ${u['username']} | ${u['email']}');
    }
  }
}
