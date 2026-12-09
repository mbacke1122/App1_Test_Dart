// etudiant.dart — la classe Etudiant (lib/models/etudiant.dart, comme dans la vidéo)

class Etudiant {
  String prenom;
  String nom;
  int matricule;
  double _moyenne =
      0; // privée (le _) : on la lit seulement via le getter moyenne
  double note;

  // Constructeur argument positionnel
  // Etudiant(this.prenom, this.nom, this.matricule, this.note);

  // Constructeur argument nommé
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });

  // pratique pour les données venant d'un Map (ex : JSON du back)
  // num car le JSON peut donner un int ou un double
  factory Etudiant.fromMap(Map<String, dynamic> map) {
    final etudiant = Etudiant(
      prenom: map['prenom'] as String,
      nom: map['nom'] as String,
      matricule: map['matricule'] as int,
      note: (map['note'] as num).toDouble(),
    );
    etudiant.calculerMoyenne();
    return etudiant;
  }

  // double get moyenne => _moyenne;
  double get moyenne {
    return _moyenne;
  }

  // calcule _moyenne à partir de note
  void calculerMoyenne() {
    // Affecte _moyenne à partir de note en %
    _moyenne = note / 20 * 100;
  }

  // appelé avec print(instance)
  @override
  String toString() {
    return 'Etudiant : $prenom $nom, matricule $matricule, note $note, moyenne $_moyenne %';
  }
}
