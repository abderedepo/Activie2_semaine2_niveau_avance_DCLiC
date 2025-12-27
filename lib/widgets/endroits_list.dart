import 'package:flutter/material.dart';
import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  const EndroitsList({super.key, required this.endroits});

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    // Si la liste est vide
    if (endroits.isEmpty) {
      return Center(
        child: Text(
          'Pas d\'endroits favoris pour le moment',
          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
        ),
      );
    }

    // Affichage avec miniatures circulaires
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => EndroitDetail(endroit: endroit),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 16.0,
            ),
            child: Row(
              children: [
                // Miniature circulaire de la photo
                CircleAvatar(
                  radius: 25,
                  backgroundImage: endroit.image != null
                      ? FileImage(endroit.image!)
                      : null,
                  child: endroit.image == null
                      ? Icon(Icons.image, color: Colors.grey[600])
                      : null,
                  backgroundColor: Colors.grey[300],
                ),
                const SizedBox(width: 16),
                // Nom de l'endroit
                Expanded(
                  child: Text(
                    endroit.nom,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}