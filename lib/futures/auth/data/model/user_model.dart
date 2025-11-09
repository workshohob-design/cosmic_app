import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String name;
  final String id;
  final String email;
  final String pw;
  final double progress;
  final int number;
  final dynamic cruated_at;

  UserModel({
    this.cruated_at ="",
    required this.name,
    required this.email,
    required this.pw,
    this.progress=0,
    this.number=0,
    this.id="",
  });

  factory UserModel.fromJson(Map<String, dynamic> map, String id) {
    return UserModel(
      cruated_at: map["cruated_at"] ?? "",
      name: map["name"] ?? "",
      email: map["email"] ?? "",
      pw: map["pw"] ?? "",
      progress: map["progress"] ?? 0,
      number: map["number"] ?? 0,
      id: id,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "cruated_at": FieldValue.serverTimestamp(),
      "email": email,
      "pw": pw,
      "name": name,
      "number": number,
      "progress": progress,
    };
  }
}
