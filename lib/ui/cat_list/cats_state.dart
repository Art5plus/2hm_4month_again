part of 'cats_bloc.dart';

@immutable
sealed class CatsState {}

final class CatsInitial extends CatsState {}

final class LoadingCatsState extends CatsState {}

final class LoadedCatsState extends CatsState {
  LoadedCatsState({required this.list});
  final List<CatModel> list;
}

final class ErrorCatsState extends CatsState{}