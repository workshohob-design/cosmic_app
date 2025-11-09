import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cosmic_app/core/error/exception.dart';
import 'package:cosmic_app/futures/home/data/model/palnet_model.dart';

abstract class HomeRemoteDataSources {
  Future<List<PalnetModel>> getPlanets();
  Future<void> addPlanet();
}

class HomeRemoteDataSourcesImpl extends HomeRemoteDataSources {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  @override
  Future<void> addPlanet() async {
    try {
      await _fireStore.collection("planets").add({
        "title": "Mercury",
        "velocity": 11.2,
        "solar_system":
            "The Solar System[c] is the gravitationally bound system of the Sun and the objects that orbit it. It formed 4.6 billion years ago from the gravitational collapse of a giant interstellar molecular cloud. The vast majority (99.86%) of the system's mass is in the Sun, with most of the remaining mass contained in the planet Jupiter. The four inner system planets—Mercury, Venus, Earth and Mars—are terrestrial planets, being composed primarily of rock and metal. The four giant planets of the outer system are substantially larger and more massive than the terrestrials. ",
        "mean_temp": 15,
        "mass": 5.97,
        "gravity": 9.8,
        "distance_from_sun": 5.97,
        "day": 24,
        "about":
            "Mars is the fourth planet from the Sun and the second-smallest planet in the Solar System, only being larger than Mercury. In the English language, Mars is named for the Roman god of war. Mars is the fourth planet from the Sun and the second-smallest planet in the Solar System, only being larger than Mercury. In the English language, Mars is named for the Roman god of war.",
      });
    } catch (e) {
      throw ServerException("Failed to add user:$e");
    }
  }

  @override
  Future<List<PalnetModel>> getPlanets() async {
    try {
      final CollectionReference ref = _fireStore.collection('planets');
      final snapshot = await ref.get();
      return snapshot.docs
          .map(
            (doc) => PalnetModel.fromJson(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();
    } catch (e) {
      throw ServerException("Failed to add user:$e");
    }
  }
}
