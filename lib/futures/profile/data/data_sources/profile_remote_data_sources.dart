import 'package:cosmic_app/core/error/exception.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:cosmic_app/futures/auth/data/services/firestore_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ProfileRemoteDataSources {
  Future<UserModel> getUser();
}

class ProfileRemoteDataSourcesImpl extends ProfileRemoteDataSources {
  @override
  Future<UserModel> getUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? ids = prefs.getString('id');


    try {
      UserModel result = UserModel(name: "", email: "", pw: "");
      final users = await FirestoreService().getUsers();
      users.forEach((e) {
        if (e.id == ids) {
          result = e;
        }
      });
      return result;
    } catch (e) {
      throw ServerException("Failed to add user:$e");
    }
  }
}
