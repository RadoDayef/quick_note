import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_note/features/home/data/note_model.dart';
import 'package:quick_note/features/home/logic/note_cubit.dart';
import 'package:quick_note/features/home/ui/widgets/note_card_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF000017),
      appBar: AppBar(
        title: Text("Quick Note", style: TextStyle(fontWeight: .bold)),
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      body: BlocBuilder<NoteCubit, NoteState>(
        builder: (context, state) {
          if (state.isLoading) {
            return Center(child: CircularProgressIndicator(color: Colors.white));
          } else if (state.error.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Icon(Icons.warning_rounded, size: 50, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(state.error, style: TextStyle(color: Colors.grey, fontSize: 24)),
                ],
              ),
            );
          } else if (state.notes.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Icon(Icons.date_range_rounded, size: 50, color: Colors.grey),
                  SizedBox(height: 16),
                  Text("No notes Found", style: TextStyle(color: Colors.grey, fontSize: 24)),
                ],
              ),
            );
          }
          return ListView.separated(
            itemCount: state.notes.length,
            itemBuilder: (_, int index) {
              NoteModel note = state.notes[index];
              return NoteCardWidget(note);
            },
            separatorBuilder: (_, _) => SizedBox(height: 16),
          );
        },
      ),
    );
  }
}
