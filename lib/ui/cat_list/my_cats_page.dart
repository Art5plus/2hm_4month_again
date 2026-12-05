import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hm2/data/models/cat_model.dart';

import 'cats_bloc.dart';

class MyCatsPage extends StatefulWidget {
  const MyCatsPage({super.key});

  @override
  State<MyCatsPage> createState() => _MyCatsPageState();
}

class _MyCatsPageState extends State<MyCatsPage> {
  final CatsBloc _catsBloc =CatsBloc();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<CatsBloc, CatsState>(
          bloc: _catsBloc,
          builder: (context, state) {
            if(state is LoadingCatsState){
              return CircularProgressIndicator.adaptive();
            }else if(state is LoadedCatsState){
              final List<CatModel> list =state.list;
              return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context,index){
                return Image.network(state.list[index].url);
              });
            }else if(state is ErrorCatsState){
              return Text(
                'Ошибка',
                style: TextStyle(
                    fontSize: 100,
                    color: Colors.red),
              );
            }else{
              return TextButton(onPressed: (){
                _catsBloc.add(LoadCatsImagesEvent());
              }, child: Text('Load'));
            }
          },
        ),
      ),
    );
  }
}
