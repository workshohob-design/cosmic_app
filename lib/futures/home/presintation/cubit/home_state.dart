import 'package:cosmic_app/futures/home/data/model/palnet_model.dart';

abstract class HomeState {
  const HomeState();
}

class HomeInit extends HomeState {
  const HomeInit();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeError extends HomeState {
  final String error;
  const HomeError({required this.error});
}

class HomeSuccess extends HomeState {
  final List<PalnetModel> messege;
  const HomeSuccess({required this.messege});
}
