import 'package:app_endroit/modele/endroit.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EndroitDetail extends StatelessWidget {
  final Endroit endroit;
  const new({super.key,required this.endroit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(endroit.nom),
      ),
      body: Column(
        children: [
          Image.file(
            endroit.image,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 16),
          Text(
            endroit.nom,
            style: Theme.of(context).textTheme.headlineSmall,
          ),

          if(endroit.adresse != null) ...[
            const SizedBox(height: 8,),
            Padding(padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              endroit.adresse!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            )
          ],

          if(endroit.aLocalisation) ...[
            SizedBox(height: 16),
            Expanded(child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(endroit.latitude!, endroit.longitude!),
                zoom: 14,
                ),
                markers: {
                  Marker(markerId: MarkerId("endroit"),
                  position: LatLng(endroit.latitude!, endroit.longitude!),
                  infoWindow : InfoWindow(title: endroit.nom)
                  )
                },
                zoomControlsEnabled: true,
                myLocationButtonEnabled: false,
              
              ))
          ]

        ],
      ),
    );
  }
}
