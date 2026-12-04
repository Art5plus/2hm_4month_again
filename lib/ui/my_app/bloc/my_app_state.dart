part of 'my_app_bloc.dart';

@immutable
sealed class MyAppState {}

final class MyAppInitial extends MyAppState {}

final class LoadingMyAppState extends MyAppState{}

final class SuccessCheckState extends MyAppState{
  SuccessCheckState({required this.responce});

  final String responce;
}

