import 'package:cosmic_app/core/error/exception.dart';
import 'package:cosmic_app/core/error/failure.dart';
import 'package:cosmic_app/futures/home/data/data_sources/home_remote_data_sources.dart';
import 'package:cosmic_app/futures/home/data/model/palnet_model.dart';
import 'package:cosmic_app/futures/home/domin/repo/home_repo.dart';
import 'package:dartz/dartz.dart';

class HomeRepoImpl extends HomeRepo {
  HomeRepoImpl(this._dataSources);
  final HomeRemoteDataSourcesImpl _dataSources;

  // @override
  // Future<Either<Failure, String>> addPlamet() async {
  //   try {
  //     final result = await _dataSources.addPlanet();
  //     return Right("ok");
  //   } on ServerException catch (e) {
  //     return Left(ServerFailue(message: e.message));
  //   } catch (e) {
  //     return Left(UnexpectedFailure(message: "Please contact devs: $e"));
  //   }
  // }

  @override
  Future<Either<Failure, List<PalnetModel>>> getPlanets()async {
    try {
      final result = await _dataSources.getPlanets();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact devs: $e"));
    }
  }
}
