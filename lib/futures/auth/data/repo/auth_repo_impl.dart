import 'package:cosmic_app/core/error/exception.dart';
import 'package:cosmic_app/core/error/failure.dart';
import 'package:cosmic_app/futures/auth/data/data_sources/auth_remote_data_sources.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:cosmic_app/futures/auth/data/services/firestore_service.dart';
import 'package:cosmic_app/futures/auth/domin/repo/auth_repo.dart';
import 'package:dartz/dartz.dart';

class AuthRepoImpl extends FAuthRepo {
  AuthRepoImpl(this._dataSources);
  final AuthRemoteDataSourcesImpl _dataSources;
  @override
  Future<Either<Failure, String>> signUp(UserModel user) async {
    try {
      final result = await _dataSources.signUp(user);
      await FirestoreService().addUser(user);
      return Right("User added sussfuly");
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact devs: $e"));
    }
  }

  @override
  Future<Either<Failure, String>> signIn(String mail, String pw) async {
    try {
      final result = await _dataSources.signIn(mail, pw);
      return Right("SignIn Sussfuly");
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact devs: $e"));
    }
  }
}
