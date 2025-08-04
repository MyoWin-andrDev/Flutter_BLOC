import 'package:bloc_counter/cubit/counter/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter Cubit"), centerTitle: true),
      body: Column(
        children: [
          Center(
            child: BlocBuilder<CounterCubit, int>(
              builder: (context, state) {
                return Text("The Value is $state", style: TextStyle(fontSize: 22));
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton.icon(
                onPressed: () {
                  BlocProvider.of<CounterCubit>(context).increment();
                },
                label: Text("Add"),
                icon: Icon(Icons.add),
              ),
              TextButton.icon(
                onPressed: () {
                  BlocProvider.of<CounterCubit>(context).decrement();
                },
                label: Text("Minus"),
                icon: Icon(Icons.remove),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                  onPressed: (){},
                  child: Text("Loading")),
              ElevatedButton(
                  onPressed: (){},
                  child: Text("Success")),
              ElevatedButton(
                  onPressed: (){},
                  child: Text("Failure"))
            ],
          )
        ],
      ),
    );
  }
}
