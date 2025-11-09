import 'package:cosmic_app/core/error/exception.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:cosmic_app/futures/auth/data/services/firestore_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthRemoteDataSources {
  Future<User?> signUp(UserModel user);
  Future<User?> signIn(String mail, String pw);
}

class AuthRemoteDataSourcesImpl extends AuthRemoteDataSources {
  final FirebaseAuth _fireAuth = FirebaseAuth.instance;

  @override
  Future<User?> signUp(UserModel user) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    try {
      final UserCredential result = await _fireAuth
          .createUserWithEmailAndPassword(email: user.email, password: user.pw);
      final id = await FirestoreService().addUser(user);
      await preferences.setString("id", id.toString());
      return result.user;
    } catch (e) {
      throw ServerException("Failed to add user:$e");
    }
  }

  @override
  Future<User?> signIn(String mail, String pw) async {
    try {
      final UserCredential result = await _fireAuth.signInWithEmailAndPassword(
        email: mail,
        password: pw,
      );
      return result.user;
    } catch (e) {
      throw ServerException("Failed to add user:$e");
    }
  }
}
