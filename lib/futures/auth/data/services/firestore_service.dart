import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cosmic_app/core/error/exception.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  Future<String> addUser(UserModel user) async {
    try {
      final users=await _fireStore.collection("users").add(user.toJson());
      return users.id;
    } catch (e) {
      throw ServerException("Failed to add user:$e");
    }
  }

  Future<List<UserModel>> getUsers() async {
    try {
      final CollectionReference ref = _fireStore.collection('users');
      final snapshot = await ref.get();
      return snapshot.docs
          .map(
            (doc) =>
                UserModel.fromJson(doc.data() as Map<String, dynamic>, doc.id),
          )
          .toList();
    } catch (e) {
      throw ServerException("Failed to add user:$e");
    }
  }
}
