import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_utilisateurs.dart';
import '../widgets/image_prise.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _imageSelectionnee;

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  void _enregistrerendroit() {
    final nomsaisi = _nomController.text;

    if (nomsaisi.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez saisir un nom d\'endroit'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    ref
        .read(endroitsprovider.notifier)
        .ajoutendroit(nomsaisi, image: _imageSelectionnee);

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ajout d\'un nouveau endroit',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.amber[700],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Champ de texte pour le nom - comme dans Figure 1-B
              TextField(
                controller: _nomController,
                decoration: InputDecoration(
                  hintText: 'Entrez le nom de l\'endroit',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.amber[700]!),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Widget pour prendre la photo - comme dans Figure 1-C
              ImagePrise(
                onphotoselectionne: (image) {
                  _imageSelectionnee = image;
                },
              ),
              const SizedBox(height: 24),

              // Bouton pour ajouter l'endroit
              ElevatedButton(
                onPressed: _enregistrerendroit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber[700],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  'Ajouter',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
