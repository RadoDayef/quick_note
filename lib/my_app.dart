import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_note/features/home/logic/note_cubit.dart';
import 'package:quick_note/features/home/ui/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Quick Note",
      home: BlocProvider(create: (context) => NoteCubit(), child: HomeScreen()),
      debugShowCheckedModeBanner: false,
    );
  }
}
