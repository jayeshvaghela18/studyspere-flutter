import 'package:dio/dio.dart';
import '../models/note_model.dart';
import 'api_service.dart';

class NoteService {
  final ApiService _apiService = ApiService();

  Future<List<Note>> getNotes() async {
    try {
      final Response response = await _apiService.getNotes();
      if (response.statusCode == 200) {
        final List<dynamic> data =
            response.data['data']; // adapting to reqres.in structure
        return data.map((json) => Note.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load notes');
      }
    } catch (e) {
      throw Exception('Error fetching notes: $e');
    }
  }

  Future<Note> createNote(String title, String content) async {
    try {
      final Response response = await _apiService.createNote(title, content);
      if (response.statusCode == 201) {
        return Note.fromJson(response.data);
      } else {
        throw Exception('Failed to create note');
      }
    } catch (e) {
      throw Exception('Error creating note: $e');
    }
  }

  // Update and Delete placeholders matching interface
  Future<void> deleteNote(String id) async {
    await _apiService.deleteNote(id);
  }
}
