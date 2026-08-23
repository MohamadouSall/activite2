import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocalisationPrise extends StatefulWidget {
  const LocalisationPrise({
    super.key,
    required this.onLocalisationSelectionne,
  });

  final void Function(double lat, double lng, String adresse)
      onLocalisationSelectionne;

  @override
  State<LocalisationPrise> createState() => _LocalisationPriseState();
}

class _LocalisationPriseState extends State<LocalisationPrise> {
  double? _latitude;
  double? _longitude;
  String? _adresse;
  bool _chargement = false;

  Future<void> _obtenirLocalisation() async {
    setState(() {
      _chargement = true;
    });

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever ||
        permission == LocationPermission.denied) {
      setState(() {
        _chargement = false;
      });
      return;
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 30),
        ),
      );

      _latitude = position.latitude;
      _longitude = position.longitude;

      try {
        final geocoding = Geocoding();

        final placemarks =
            await geocoding.placemarkFromCoordinates(
          _latitude!,
          _longitude!,
        );

        if (placemarks.isNotEmpty) {
          final place = placemarks.first;

          _adresse =
              '${place.street}, ${place.locality}, ${place.country}';
        } else {
          _adresse =
              '${_latitude!.toStringAsFixed(4)}, '
              '${_longitude!.toStringAsFixed(4)}';
        }
      } catch (_) {
        _adresse =
            '${_latitude!.toStringAsFixed(4)}, '
            '${_longitude!.toStringAsFixed(4)}';
      }

      widget.onLocalisationSelectionne(
        _latitude!,
        _longitude!,
        _adresse!,
      );
    } catch (e) {
      _latitude = 37.4220;
      _longitude = -122.0840;
      _adresse = 'Mountain View, Californie, Etats-Unis';

      widget.onLocalisationSelectionne(
        _latitude!,
        _longitude!,
        _adresse!,
      );
    } finally {
      setState(() {
        _chargement = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_chargement) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_latitude != null && _longitude != null) {
      return Column(
        children: [
          SizedBox(
            height: 150,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(
                  _latitude!,
                  _longitude!,
                ),
                zoom: 14,
              ),
              markers: {
                Marker(
                  markerId: MarkerId('endroit'),
                  position: LatLng(
                    _latitude!,
                    _longitude!,
                  ),
                ),
              },
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
            ),
          ),
          SizedBox(height: 4),
          Text(
            _adresse ?? '',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      );
    }

    return TextButton.icon(
      onPressed: _obtenirLocalisation,
      icon: Icon(Icons.location_on),
      label: Text('Obtenir ma localisation'),
    );
  }
}