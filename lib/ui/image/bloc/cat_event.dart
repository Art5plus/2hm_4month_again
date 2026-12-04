part of 'cat_bloc.dart';

@immutable
sealed class CatEvent {}

final class LoadCatImageEvent extends CatEvent {}
