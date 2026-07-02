import 'package:bingo/bingo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_note/features/home/data/note_model.dart';

part 'note_state.dart';

class NoteCubit extends Cubit<NoteState> {
  NoteCubit() : super(NoteState(isLoading: true, notes: [])) {
    _loadNotes();
  }

  void _loadNotes() {
    emit(state.copyWith(isLoading: true));
    try {
      if ("notesCount".isMarked) {
        List<NoteModel> notes = [];
        for (int index = 0; index < (Bingo.call<int>("notesCount") ?? 0); index++) {
          NoteModel note = Bingo.call<NoteModel>("note_$index")!;
          notes.add(note);
        }
        emit(state.copyWith(isLoading: false, notes: notes, error: ""));
      } else {
        emit(state.copyWith(isLoading: false, notes: [], error: ""));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void uploadNotes(NoteModel note) {
    emit(state.copyWith(isLoading: true));
    try {
      state.notes.add(note);
      if ("notesCount".isMarked) {
        int count = Bingo.call<int>("notesCount")!;
        Bingo.mark("note_$count", note);
        Bingo.mark("notesCount", count + 1);
      } else {
        Bingo.mark("note_0", note);
        Bingo.mark("notesCount", 1);
      }
      List<NoteModel> currentNotes = state.notes;
      currentNotes.add(note);
      emit(state.copyWith(isLoading: false, notes: currentNotes));
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }
}
