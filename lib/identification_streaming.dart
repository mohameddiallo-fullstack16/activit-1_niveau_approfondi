import 'package:flutter/material.dart';
import 'album_streaming.dart';

/* affichage d'une carte pour une emission de streaming */

class IdentificationStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;
// representation d'une carte pour une emission de streaming
  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });
// affichage d'une carte pour une emission de streaming
  @override
  Widget build(BuildContext context) {
    return Card(
    margin: const EdgeInsets.all(8),
    elevation: 2,
    shadowColor: Colors.black12,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(color: Colors.grey.shade200),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AlbumStreaming(
              tagStream: tagStream,
              imageStream: imageStream,
              NomStream: NomStream,
              ChaineRadio: ChaineRadio,
            ),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Hero(
          tag: tagStream,
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset(
              imageStream,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                NomStream,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                ChaineRadio,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
    )
  );
  }
}