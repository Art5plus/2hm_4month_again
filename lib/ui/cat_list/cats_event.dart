part of 'cats_bloc.dart';

@immutable
sealed class CatsEvent {}

final class LoadCatsImagesEvent extends CatsEvent{}