import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/note_model.dart';
import '../services/note_service.dart';

final noteServiceProvider = Provider<NoteService>((ref) => NoteService());

final notesProvider =
    StateNotifierProvider<NotesNotifier, AsyncValue<List<Note>>>((ref) {
      return NotesNotifier(ref.watch(noteServiceProvider));
    });

class NotesNotifier extends StateNotifier<AsyncValue<List<Note>>> {
  final NoteService _noteService;

  NotesNotifier(this._noteService) : super(const AsyncValue.loading()) {
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    try {
      state = const AsyncValue.loading();
      final notes = await _noteService.getNotes();
      state = AsyncValue.data(notes);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addNote(String title, String content) async {
    try {
      final newNote = await _noteService.createNote(title, content);
      final currentNotes = state.value ?? [];
      state = AsyncValue.data([...currentNotes, newNote]);
    } catch (e, st) {
      // Handle error, maybe show snackbar via a separate UI listener
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      await _noteService.deleteNote(id);
      final currentNotes = state.value ?? [];
      state = AsyncValue.data(currentNotes.where((n) => n.id != id).toList());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
