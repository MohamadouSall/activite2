import 'dart:io';

import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Endroit {
  final String id;
  final String nom;
  final File image;
  final double? latitude;
  final double? longitude;
  final String? adresse;

  Endroit({
    String? id,
    required this.nom,
    required this.image,
    this.latitude,
    this.longitude,
    this.adresse,
  }) : id = id ?? uuid.v4();

  bool get aLocalisation => latitude != null && longitude != null;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'nom': nom,
      'image': image.path,
      'latitude': latitude,
      'longitude': longitude,
      'adresse': adresse,
    };
  }

  factory Endroit.fromMap(Map<String, Object?> map) {
    return Endroit(
      id: map['id'] as String,
      nom: map['nom'] as String,
      image: File(map['image'] as String),
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      adresse: map['adresse'] as String?,
    );
  }
}
