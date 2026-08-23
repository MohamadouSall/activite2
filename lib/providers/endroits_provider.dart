import 'dart:io';

import 'package:app_endroit/database/database_helper.dart';
import 'package:app_endroit/modele/endroit.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EndroitsProvider extends Notifier<List<Endroit>> {
  final DatabaseHelper _database = DatabaseHelper.instance;

  @override
  List<Endroit> build() {
    _chargerEndroits();
    return [];
  }

  Future<void> _chargerEndroits() async {
    final endroits = await _database.recupererEndroits();
    state = endroits;
  }

  Future<void> ajouterEndroit({
    required String nom,
    required File image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) async {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
      longitude: longitude,
      latitude: latitude,
      adresse: adresse,
    );

    await _database.insererEndroit(nouvelEndroit);
    state = [nouvelEndroit, ...state];
  }

  Future<void> supprimerEndroit(String id) async {
    await _database.supprimerEndroit(id);
    state = state.where((e) => e.id != id).toList();
  }
}

final endroitsProvider =
    NotifierProvider<EndroitsProvider, List<Endroit>>(
  EndroitsProvider.new,
);
