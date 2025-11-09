import 'package:cosmic_app/core/error/failure.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:dartz/dartz.dart';

abstract class FAuthRepo {
  Future<Either<Failure, String>> signUp(UserModel user);

  Future<Either<Failure, String>> signIn(String mail, String pw);
}
