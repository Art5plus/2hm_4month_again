import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hm2/ui/my_app/bloc/my_app_bloc.dart';

class MyAppPage extends StatefulWidget {
  const MyAppPage({super.key});

  @override
  State<MyAppPage> createState() => _MyAppPageState();
}

class _MyAppPageState extends State<MyAppPage> {
  final MyAppBloc _myAppBloc = MyAppBloc();

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final style =TextStyle(fontSize: 100);
    return Scaffold(
      body: Center(child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BlocBuilder<MyAppBloc, MyAppState>(
            bloc: _myAppBloc,
            builder: (context, state) {
              if(state is SuccessCheckState){
                return Text('Data is ${state.responce}',style: style,);
              }
              if(state is LoadingMyAppState){
                return Center(child: CircularProgressIndicator.adaptive(),);
              }
              return Text('Data is ...',style: style,);
            },
          ),
          TextField(controller: controller),
        ],
      )),
      floatingActionButton: FloatingActionButton(onPressed: () {
        _myAppBloc.add(CheckDataEvent(value: int.parse(controller.text)));
      }),
    );
  }
}