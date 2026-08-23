import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({
    super.key,
    required this.onPhotoSelectionne,
  });

  final void Function(File image) onPhotoSelectionne;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  Future<void> _prendrePhoto() async {
    final imagePicker = ImagePicker();

    final photoPrise = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photoPrise == null) return;

    setState(() {
      _photoSelectionnee = File(photoPrise.path);
    });

    widget.onPhotoSelectionne(_photoSelectionnee!);
  }

  @override
  Widget build(BuildContext context) {
    if (_photoSelectionnee == null) {
      return TextButton.icon(
        onPressed: _prendrePhoto,
        icon: const Icon(Icons.camera_alt),
        label: const Text('Prendre une photo'),
      );
    }

    return GestureDetector(
      onTap: _prendrePhoto,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.file(
          _photoSelectionnee!,
          width: double.infinity,
          height: 200,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}