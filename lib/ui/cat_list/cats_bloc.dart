import 'package:bloc/bloc.dart';
import 'package:hm2/data/repository/animal_repository.dart';
import 'package:meta/meta.dart';

import '../../data/models/cat_model.dart';

part 'cats_event.dart';
part 'cats_state.dart';

class CatsBloc extends Bloc<CatsEvent, CatsState> {
  final AnimalRepository _animalRepository =AnimalRepository();
  CatsBloc() : super(CatsInitial()) {
    on<LoadCatsImagesEvent>((event, emit) async{
      try{
        emit(LoadingCatsState());
        final List<CatModel> catList =await _animalRepository.getCats();
        emit(LoadedCatsState(list: catList));
      }catch(error){
        emit(ErrorCatsState());
      }
    });
  }
}
