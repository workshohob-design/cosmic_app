import 'package:cosmic_app/core/error/failure.dart';
import 'package:cosmic_app/futures/home/data/model/palnet_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  // Future<Either<Failure, String>> addPlamet();

  Future<Either<Failure, List<PalnetModel>>> getPlanets();
}
