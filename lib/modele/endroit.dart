import 'dart:io';
import 'package:uuid/uuid.dart';

// Créer une constante instance de la classe Uuid
const uuid = Uuid();

class Endroit {
  Endroit({required this.nom, this.image}) : id = uuid.v4();

  final String id;
  final String nom;
  final File? image;
}
