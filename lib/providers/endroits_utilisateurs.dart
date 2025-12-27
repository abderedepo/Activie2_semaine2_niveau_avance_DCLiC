import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';

class EndroitsUtilisateur extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateur() : super(const []);

  void ajoutendroit(String nom, {File? image}) {
    final nouveauEndroit = Endroit(nom: nom, image: image);
    state = [nouveauEndroit, ...state];
  }
}

// Création d'un fournisseur
// Ce provider utilise EndroitsUtilisateur et une liste d'endroits
final endroitsprovider =
    StateNotifierProvider<EndroitsUtilisateur, List<Endroit>>(
      (ref) => EndroitsUtilisateur(),
    );
