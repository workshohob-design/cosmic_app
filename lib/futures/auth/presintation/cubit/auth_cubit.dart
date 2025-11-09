import 'package:cosmic_app/core/error/failure.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:cosmic_app/futures/auth/data/repo/auth_repo_impl.dart';
import 'package:cosmic_app/futures/auth/presintation/cubit/auth_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FAuthCubit extends Cubit<FAuthState> {
  FAuthCubit(this._repo) : super(FAuthInit());
  final AuthRepoImpl _repo;

  Future<void> SignUp(UserModel user) async {
    emit(FAuthLoading());
    final Either<Failure, String> result = await _repo.signUp(user);
    result.fold(
      (error) => emit(FAuthError(error: error.message)),
      (messege) => emit(FAuthSuccess(messege: messege)),
    );
  }

  Future<void> SignIn({required String mail, required String pw}) async {
    emit(FAuthLoading());
    final Either<Failure, String> result = await _repo.signIn(mail, pw);
    result.fold(
      (error) => emit(FAuthError(error: error.message)),
      (messege) => emit(FAuthSuccess(messege: messege)),
    );
  }
}
