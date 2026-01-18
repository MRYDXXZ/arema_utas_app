import 'package:flutter/material.dart';

class Match {
  final String date;
  final String homeTeam;
  final String awayTeam;
  final String stadium;
  final int? homeScore;
  final int? awayScore;

  Match({
    required this.date,
    required this.homeTeam,
    required this.awayTeam,
    required this.stadium,
    this.homeScore,
    this.awayScore,
  });

  factory Match.fromJson(Map<String, dynamic> json) {
    return Match(
      date: json['date'],
      homeTeam: json['homeTeam'],
      awayTeam: json['awayTeam'],
      stadium: json['stadium'],
      homeScore: json['homeScore'],
      awayScore: json['awayScore'],
    );
  }

  bool get isFinished => homeScore != null && awayScore != null;

  bool get isHomeMatch => homeTeam == 'Arema FC';

  String get resultLabel {
    if (!isFinished) return '';

    if (isHomeMatch) {
      if (homeScore! > awayScore!) return 'Menang';
      if (homeScore! < awayScore!) return 'Kalah';
      return 'Seri';
    } else {
      if (awayScore! > homeScore!) return 'Menang';
      if (awayScore! < homeScore!) return 'Kalah';
      return 'Seri';
    }
  }

  Color get resultColor {
    switch (resultLabel) {
      case 'Menang':
        return Colors.green;
      case 'Seri':
        return Colors.orange;
      case 'Kalah':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
