import 'package:equatable/equatable.dart';

abstract class OnBoardingState extends Equatable {

  @override
  List<Object> get props => [];
}

final class OnBoardingInitial extends OnBoardingState {}

final class OnBoardingPageChanged extends OnBoardingState {
  final int currentPage;

  OnBoardingPageChanged(this.currentPage);

  @override
  List<Object> get props => [currentPage];
}

final class OnBoardingCompleted extends OnBoardingState {}