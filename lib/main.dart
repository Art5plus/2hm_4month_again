import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hm2/ui/cat_list/my_cats_page.dart';
import 'package:hm2/ui/image/my_cat_page.dart';
import 'package:hm2/ui/my_app/my_app_page.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';

void main() {
  Bloc.observer = TalkerBlocObserver();
  runApp(MaterialApp(home: const MyCatsPage()));
}