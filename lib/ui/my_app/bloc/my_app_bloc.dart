import 'package:bloc/bloc.dart';
import 'package:hm2/data/repository/check_data_reposiroty.dart';
import 'package:meta/meta.dart';

part 'my_app_event.dart';
part 'my_app_state.dart';

class MyAppBloc extends Bloc<MyAppEvent, MyAppState> {
  final CheckDataRepository _repository = CheckDataRepository();
  MyAppBloc() : super(MyAppInitial()) {
    on<CheckDataEvent>((event, emit) {
      emit(LoadingMyAppState());
      final String _responce = _repository.checkData(event.value);
      emit(SuccessCheckState(responce: _responce));
    });
  }
}
