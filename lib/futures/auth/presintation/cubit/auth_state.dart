abstract class FAuthState {
  const FAuthState();
}

class FAuthInit extends FAuthState {
  const FAuthInit();
}

class FAuthLoading extends FAuthState {
  const FAuthLoading();
}

class FAuthError extends FAuthState {
  final String error;
  const FAuthError({required this.error});
}

class FAuthSuccess extends FAuthState {
  final String messege;
  const FAuthSuccess({required this.messege});
}
