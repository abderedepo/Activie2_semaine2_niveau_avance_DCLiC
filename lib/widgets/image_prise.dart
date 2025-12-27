import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({
    super.key,
    required this.onphotoselectionne,
  });

  final void Function(File image) onphotoselectionne;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoselectionne;

  void _prendrePhoto() async {
    final imagePicker = ImagePicker();
    final photoprise = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photoprise == null) {
      return;
    }

    setState(() {
      _photoselectionne = File(photoprise.path);
    });

    widget.onphotoselectionne(_photoselectionne!);
  }

  @override
  Widget build(BuildContext context) {
    // Si aucune photo n'a été prise - afficher le bouton (Figure 1-B)
    if (_photoselectionne == null) {
      return Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextButton.icon(
          onPressed: _prendrePhoto,
          icon: Icon(
            Icons.camera_alt,
            color: Colors.grey[600],
            size: 28,
          ),
          label: Text(
            'Prendre une photo',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 16,
            ),
          ),
        ),
      );
    }

    // Si une photo a été prise - afficher l'aperçu (Figure 1-C)
    return GestureDetector(
      onTap: _prendrePhoto,
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            _photoselectionne!,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
      ),
    );
  }
}
