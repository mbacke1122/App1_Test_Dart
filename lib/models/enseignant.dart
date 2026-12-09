// enseignant.dart — hérite de Personne

import 'personne.dart';

class Enseignant extends Personne {
  final String matiere; // le seul attribut propre à l'enseignant

  // super.prenom etc. : ça passe direct au constructeur de Personne
  Enseignant(super.prenom, super.nom, super.matricule, this.matiere);

  @override
  String toString() {
    return 'Enseignant : $prenom $nom, matricule $matricule, matière $matiere';
  }
}
