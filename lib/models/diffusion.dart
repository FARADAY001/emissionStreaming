class Diffusion {
  final String nom;
  final DateTime date;

  const Diffusion({
    required this.nom,
    required this.date,
  });

  // Formate la date en "YYYY-MM-DD"
  String get dateFormatee =>
      '${date.year}-${date.month.toString().padLeft(2,'0')}-${date.day.toString().padLeft(2,'0')}';
}