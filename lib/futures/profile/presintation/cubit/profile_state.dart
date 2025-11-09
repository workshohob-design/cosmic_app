import 'package:cosmic_app/futures/auth/data/model/user_model.dart';

abstract class ProfileState {
  const ProfileState();
}

class ProfielInit extends ProfileState {
  const ProfielInit();
}

class ProfielLoading extends ProfileState {
  const ProfielLoading();
}

class ProfielError extends ProfileState {
  final String error;
  const ProfielError({required this.error});
}

class ProfielSuccess extends ProfileState {
  final UserModel messege;
  const ProfielSuccess({required this.messege});
}
