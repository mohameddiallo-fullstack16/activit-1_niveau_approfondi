
/// Représente une diffusion d'une émission
class Diffusion {
  final int numero;
  final DateTime date;
  final Duration duree;

  const Diffusion({
    required this.numero,
    required this.date,
    required this.duree,
  });
}
