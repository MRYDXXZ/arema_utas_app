class Player {
  final String name;
  final String position; // GK, DF, MF, FW
  final int number;
  final String image;
  final String countryCode; // id, br, co, etc.

  Player({
    required this.name,
    required this.position,
    required this.number,
    required this.image,
    required this.countryCode,
  });
}
