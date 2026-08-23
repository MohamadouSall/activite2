import 'package:app_endroit/modele/endroit.dart';
import 'package:app_endroit/vues/endroit_detail.dart';
import 'package:flutter/material.dart';

class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;
  const new({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.place_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Aucun endroit favori pour le moment.',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Appuyer sur + pour ajouter un',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: FileImage(endroit.image),
            radius: 26,
          ),
          title: Text(endroit.nom),

          subtitle: endroit.adresse != null
              ? Text(
                  endroit.adresse!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                )
              : null,
          trailing: Icon(Icons.chevron_right),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => EndroitDetail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}
