import 'package:flutter/material.dart';
import '../models/match.dart';
import '../services/match_api_service.dart';

class MatchProvider extends ChangeNotifier {
  final MatchApiService _apiService = MatchApiService();

  List<Match> matches = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchMatches() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      matches = await _apiService.fetchMatches();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
