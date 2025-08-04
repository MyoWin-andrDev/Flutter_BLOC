import 'package:bloc_counter/cubit/counter/counter_cubit.dart';
import 'package:bloc_counter/cubit/network/network_loading_cubit.dart';
import 'package:bloc_counter/ui/Home.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CounterCubit>(create: (_) => CounterCubit()),
        BlocProvider<NetworkLoadingCubit>(create: (_) => NetworkLoadingCubit())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Home(),
      ),
    );
  }
}
