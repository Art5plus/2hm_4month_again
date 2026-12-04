part of 'my_app_bloc.dart';

@immutable
sealed class MyAppEvent {}

class CheckDataEvent extends MyAppEvent {
  CheckDataEvent({required this.value});
  final dynamic value;

}
