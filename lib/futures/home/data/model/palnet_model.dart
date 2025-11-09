class PalnetModel {
  final double gravity;
  final String id;
  final double mass;
  final int mean_temp;
  final double distance_from_sun;
  final int day;
  final String about;
  final String solar_system;
  final String title;
  final double velocity;

  PalnetModel({
    required this.about,
    required this.title,
    required this.solar_system,
    required this.day,
    required this.mean_temp,
    required this.mass,
    required this.gravity,
    required this.velocity,
    required this.id,
    required this.distance_from_sun,
  });

  factory PalnetModel.fromJson(Map<String, dynamic> map, String id) {
    return PalnetModel(
      id: id,
      about: map["about"] ?? '',
      title: map["title"] ?? '',
      solar_system: map["solar_system"] ?? '',
      day: map["day"] ?? 0,
      mean_temp: map["mean_temp"] ?? 0,
      mass: map["mass"] ?? 0,
      gravity: map["gravity"] ?? 0,
      velocity: map["velocity"] ?? 0,
      distance_from_sun: map["distance_from_sun"] ?? 0,
    );
  }
}
