import 'package:cosmic_app/core/error/failure.dart';
import 'package:cosmic_app/futures/home/data/model/palnet_model.dart';
import 'package:cosmic_app/futures/home/data/repo/home_repo_impl.dart';
import 'package:cosmic_app/futures/home/presintation/cubit/home_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repo) : super(HomeInit());
  final HomeRepoImpl _repo;

  // Future<void> addPlanet() async {
  //   emit(HomeLoading());
  //   final Either<Failure, String> result = await _repo.addPlamet();
  //   result.fold(
  //     (error) => emit(HomeError(error: error.message)),
  //     (messege) => emit(HomeSuccess(messege: messege)),
  //   );
  // }

  Future<void> getPlanets() async {
    emit(HomeLoading());
    final Either<Failure, List<PalnetModel>> result = await _repo.getPlanets();
    result.fold(
      (error) => emit(HomeError(error: error.message)),
      (messege) => emit(HomeSuccess(messege: messege)),
    );
  }
}
