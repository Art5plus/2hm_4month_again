part of 'cat_bloc.dart';

@immutable
sealed class CatState {}

final class CatInitial extends CatState {}

final class LoadingImgState extends CatState {}

final class ErrorImgState extends CatState {}

final class LoadedImgState extends CatState {
  LoadedImgState({required this.img});

  final String img;
}