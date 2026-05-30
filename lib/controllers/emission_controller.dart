import 'dart:math';
import '../models/emission.dart';
import '../models/diffusion.dart';

//coordonne les données
class EmissionController {
  // Liste privée des émissions
  final List<Emission> _emissions = [
    const Emission(
      id: 'doc',
      nom: 'Documentaires',
      chaineRadio: 'Radio 4',
      cheminImage: 'assets/images/doc.jpg',
    ),
    const Emission(
      id: 'mode',
      nom: 'Tendances Mode',
      chaineRadio: 'Radio 3',
      cheminImage: 'assets/images/mode.jpg',
    ),
    const Emission(
      id: 'crime',
      nom: 'Enquêtes Criminelles',
      chaineRadio: 'Radio 2',
      cheminImage: 'assets/images/crime.jpg',
    ),
    const Emission(
      id: 'foot',
      nom: 'Match de Foot',
      chaineRadio: 'Radio 5',
      cheminImage: 'assets/images/foot.jpg',
    ),
    const Emission(
      id: 'meteo',
      nom: 'Streaming Météo',
      chaineRadio: 'Radio 1',
      cheminImage: 'assets/images/meteo.jpg',
    ),
    const Emission(
      id: 'news',
      nom: 'Que des news',
      chaineRadio: 'Radio 4',
      cheminImage: 'assets/images/news.jpg',
    ),
  ];

  // Retourne toutes les émissions
  List<Emission> getEmissions() => List.unmodifiable(_emissions);

  // Retourne une émission par son id
  Emission? getEmissionParId(String id) {
    try {
      return _emissions.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  // Génèration de 5 diffusions aléatoires pour une émission
  List<Diffusion> genererDiffusions(Emission emission) {
    final random = Random();
    return List.generate(5, (i) {
      final mois = random.nextInt(12) + 1;
      final jour = random.nextInt(28) + 1;
      return Diffusion(
        nom: 'Diffusion ${i + 1}',
        date: DateTime(2026, mois, jour),
      );
    });
  }
}