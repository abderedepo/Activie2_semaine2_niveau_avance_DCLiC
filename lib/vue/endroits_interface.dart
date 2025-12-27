import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_utilisateurs.dart';
import '../widgets/endroits_list.dart';
import 'ajout_endroit.dart';

class EndroitsInterface extends ConsumerWidget {
  const EndroitsInterface({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Ceci crée un listener des changements des données
    final endroitsutilisateur = ref.watch(endroitsprovider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mes endroits préférés',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.amber[700],
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AjoutEndroit()),
              );
            },
            icon: const Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
      body: EndroitsList(endroits: endroitsutilisateur),
    );
  }
}
