import 'package:flutter/material.dart';
import '../modele/endroit.dart';

class EndroitDetail extends StatelessWidget {
  const EndroitDetail({super.key, required this.endroit});

  final Endroit endroit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(endroit.nom, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[800],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image de l'endroit en plein écran
          if (endroit.image != null)
            Expanded(
              child: Image.file(
                endroit.image!,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            )
          else
            Expanded(
              child: Container(
                color: Colors.grey[300],
                child: Center(
                  child: Icon(Icons.image, size: 100, color: Colors.grey[500]),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
