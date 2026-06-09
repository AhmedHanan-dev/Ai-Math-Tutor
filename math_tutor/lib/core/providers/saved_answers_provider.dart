import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:math_tutor/core/models/saved_answer.dart';

class SavedAnswersProvider extends ChangeNotifier {
  List<SavedAnswer> _savedAnswers = [];
  List<SavedAnswer> _filteredAnswers = [];
  String _searchQuery = '';

  List<SavedAnswer> get savedAnswers =>
      _searchQuery.isEmpty ? _savedAnswers : _filteredAnswers;

  SavedAnswersProvider() {
    _loadSavedAnswers();
  }

  Future<void> _loadSavedAnswers() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString('saved_answers');
    if (savedData != null) {
      final List<dynamic> decoded = jsonDecode(savedData);
      _savedAnswers = decoded.map((e) => SavedAnswer.fromJson(e)).toList();
      _savedAnswers.sort((a, b) => b.savedAt.compareTo(a.savedAt));
      notifyListeners();
    }
  }

  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded =
        jsonEncode(_savedAnswers.map((e) => e.toJson()).toList());
    await prefs.setString('saved_answers', encoded);
  }

  void addAnswer(SavedAnswer answer) {
    _savedAnswers.insert(0, answer);
    _saveToStorage();
    _applySearch();
    notifyListeners();
  }

  void deleteAnswer(String id) {
    _savedAnswers.removeWhere((a) => a.id == id);
    _saveToStorage();
    _applySearch();
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query.toLowerCase();
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    if (_searchQuery.isEmpty) {
      _filteredAnswers = [];
      return;
    }
    _filteredAnswers = _savedAnswers
        .where((answer) =>
            answer.question.toLowerCase().contains(_searchQuery) ||
            answer.topic.toLowerCase().contains(_searchQuery) ||
            answer.concept.toLowerCase().contains(_searchQuery) ||
            answer.answer.toLowerCase().contains(_searchQuery))
        .toList();
  }

  void clearSearch() {
    _searchQuery = '';
    _filteredAnswers = [];
    notifyListeners();
  }
}
