import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hm2/ui/image/bloc/cat_bloc.dart';

class MyCatPage extends StatefulWidget {
  const MyCatPage({super.key});

  @override
  State<MyCatPage> createState() => _MyCatPageState();
}

class _MyCatPageState extends State<MyCatPage> {
  final CatBloc _catBloc = CatBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<CatBloc, CatState>(
          bloc: _catBloc,
          builder: (context, state) {
            if (state is ErrorImgState){
              return Text('Ошибка!!!',style: TextStyle(fontSize: 100, color: Colors.red),);
            }
            if (state is LoadingImgState){
              return CircularProgressIndicator.adaptive();
            }
            if(state is LoadedImgState){
              return Image.network(state.img);
            }
            return TextButton(onPressed: (){
              _catBloc.add(LoadCatImageEvent());
            }, child: Text('Load', style: TextStyle(fontSize: 100),));
          },
        ),
      ),
    );
  }
}