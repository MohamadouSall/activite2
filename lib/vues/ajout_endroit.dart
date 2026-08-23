import 'dart:io';

import 'package:app_endroit/providers/endroits_provider.dart';
import 'package:app_endroit/widgets/image_prise.dart';
import 'package:app_endroit/widgets/localisation_prise.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _ajoutEndroitState();
}

class _ajoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomContolller = TextEditingController();
  File? _imageSelectionne;
  double? _latitude;
  double? _longetude;
  String? _adresse;

  @override
  void dispose() {
    _nomContolller.dispose();
    super.dispose();
  }

  void _surLocalisationSelectionne(
    double lat,
    double lng,
    String adresse,
  ) {
    setState(() {
      _latitude = lat;
      _longetude = lng;
      _adresse = adresse;
    });
  }

  void _surPhotoSelectionnee(File image) {
    setState(() {
      _imageSelectionne = image;
    });
  }

  Future<void> _enregistrerEndroit() async {
    final nom = _nomContolller.text.trim();

    if (nom.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veuillez saisir un nom")),
      );
      return;
    }

    if (_imageSelectionne == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veuillez prendre une photo")),
      );
      return;
    }

    await ref.read(endroitsProvider.notifier).ajouterEndroit(
          nom: nom,
          image: _imageSelectionne!,
          latitude: _latitude,
          longitude: _longetude,
          adresse: _adresse,
        );

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajouter d'un nouvel endroit"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nomContolller,
              decoration: InputDecoration(
                labelText: "Nom de l'endroit",
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            SizedBox(height: 16),
            Text(
              'Photo',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),

            ImagePrise(
              onPhotoSelectionne: _surPhotoSelectionnee,
            ),

            const SizedBox(height: 16),

            Text(
              "Localisation",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 8),

            LocalisationPrise(
              onLocalisationSelectionne: _surLocalisationSelectionne,
            ),

            SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: _enregistrerEndroit,
              icon: Icon(Icons.save),
              label: Text("Enregistrer l'endroit"),
            ),
          ],
        ),
      ),
    );
  }
}