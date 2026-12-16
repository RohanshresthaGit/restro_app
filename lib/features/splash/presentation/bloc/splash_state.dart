import 'package:equatable/equatable.dart';

enum ServerStatus { healthy, unhealthy }

sealed class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object?> get props => [];
}

class SplashInitial extends SplashState {
  const SplashInitial();
}

class Authenticated extends SplashState {
  const Authenticated();
}

class Unauthenticated extends SplashState {
  const Unauthenticated();
}

class ShowOnboarding extends SplashState {
  const ShowOnboarding();
}