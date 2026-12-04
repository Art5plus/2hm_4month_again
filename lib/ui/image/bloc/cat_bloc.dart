import 'package:bloc/bloc.dart';
import 'package:hm2/data/repository/animal_repository.dart';
import 'package:meta/meta.dart';

part 'cat_event.dart';
part 'cat_state.dart';

class CatBloc extends Bloc<CatEvent, CatState> {
  final AnimalRepository repository = AnimalRepository();

  CatBloc() : super(CatInitial()) {
    on<LoadCatImageEvent>((event, emit) async {
      try {
        emit(LoadingImgState());

        final String imgCat = await repository.getCatImage();

        emit(LoadedImgState(img: imgCat));
      } catch (error, stackTrace) {
        print(error);
        print(stackTrace);

        emit(ErrorImgState());
      }
    });
  }
}