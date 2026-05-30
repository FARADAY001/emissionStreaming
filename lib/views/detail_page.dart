import 'package:flutter/material.dart';
import '../models/emission.dart';
import '../models/diffusion.dart';

// Page de détail, reçoit Emission + liste de diffusions
class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;

  const DetailPage({
    super.key,
    required this.emission,
    required this.diffusions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.favorite_border, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Hero
            Hero(
              tag: emission.id,
              child: Image.asset(
                emission.cheminImage,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 250,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image_not_supported, size: 60),
                ),
              ),
            ),

            // Bande 
            Container(
              width: double.infinity,
              color: const Color(0xFF6A0DAD),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    emission.nom,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    emission.chaineRadio,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Liste des diffusions
            ...diffusions.map(
              (d) => ListTile(
                leading: const Icon(Icons.volume_up, color: Colors.black54),
                title: Text(
                  '${d.nom}  •  Date: ${d.dateFormatee}',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}