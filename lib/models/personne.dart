// personne.dart — classe mère abstraite (étudiant / enseignant)
// abstract : on ne peut pas faire Personne(...) directement

abstract class Personne {
  // les trois trucs communs, du coup je les mets ici
  final String prenom;
  final String nom;
  final int matricule;

  Personne(this.prenom, this.nom, this.matricule);
}
