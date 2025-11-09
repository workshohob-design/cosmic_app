import 'package:cosmic_app/core/error/exception.dart';
import 'package:cosmic_app/core/error/failure.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:cosmic_app/futures/profile/data/data_sources/profile_remote_data_sources.dart';
import 'package:cosmic_app/futures/profile/domin/repo/prorile_repo.dart';
import 'package:dartz/dartz.dart';

class ProfileRepoImpl extends ProfileRepo {
  ProfileRepoImpl(this._dataSources);
  final ProfileRemoteDataSourcesImpl _dataSources;
  @override
  Future<Either<Failure, UserModel>> getUser() async {
    try {
      final result = await _dataSources.getUser();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact devs: $e"));
    }
  }
}
