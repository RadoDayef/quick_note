part of 'note_cubit.dart';

class NoteState {
  final String error;
  final bool isLoading;
  final List<NoteModel> notes;

  const NoteState({this.isLoading = false, this.error = "", this.notes = const []});

  NoteState copyWith({String? error, bool? isLoading, List<NoteModel>? notes}) {
    return NoteState(error: error ?? this.error, isLoading: isLoading ?? this.isLoading, notes: notes ?? this.notes);
  }
}
