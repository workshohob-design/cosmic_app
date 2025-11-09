import 'package:cosmic_app/core/error/failure.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:cosmic_app/futures/profile/data/repo/profile_repo_impl.dart';
import 'package:cosmic_app/futures/profile/presintation/cubit/profile_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repo) : super(ProfielInit());
  final ProfileRepoImpl _repo;

  Future<void> getUser() async {
    emit(ProfielLoading());
    final Either<Failure, UserModel> result = await _repo.getUser();
    result.fold(
      (error) => emit(ProfielError(error: error.message)),
      (messege) => emit(ProfielSuccess(messege: messege)),
    );
  }
}
