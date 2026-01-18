import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/match_provider.dart';
import '../models/match.dart';

class MatchScheduleScreen extends StatefulWidget {
  const MatchScheduleScreen({super.key});

  @override
  State<MatchScheduleScreen> createState() => _MatchScheduleScreenState();
}

class _MatchScheduleScreenState extends State<MatchScheduleScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<MatchProvider>().fetchMatches();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertandingan'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 800) {
            return _buildDesktopLayout(context);
          } else {
            return _buildMobileLayout(context);
          }
        },
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Consumer<MatchProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.errorMessage != null) {
          return Center(child: Text(provider.errorMessage!));
        }

        final matches = provider.matches;

        final homeMatches =
            matches.where((m) => m.homeTeam == 'Arema FC' && !m.isFinished).toList();

        final awayMatches =
            matches.where((m) => m.awayTeam == 'Arema FC' && !m.isFinished).toList();

        final finishedMatches =
            matches.where((m) => m.isFinished).toList();

        return Row(
          children: [
            _MatchColumn(
                title: 'Home', color: Colors.green, matches: homeMatches),
            _MatchColumn(
                title: 'Away', color: Colors.orange, matches: awayMatches),
            _ResultColumn(
                title: 'Hasil', color: Colors.blue, matches: finishedMatches),
          ],
        );
      },
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: 'Home'),
              Tab(text: 'Away'),
              Tab(text: 'Hasil'),
            ],
          ),
          Expanded(
            child: Consumer<MatchProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.errorMessage != null) {
                  return Center(child: Text(provider.errorMessage!));
                }

                final matches = provider.matches;

                final homeMatches = matches
                    .where((m) => m.homeTeam == 'Arema FC' && !m.isFinished)
                    .toList();

                final awayMatches = matches
                    .where((m) => m.awayTeam == 'Arema FC' && !m.isFinished)
                    .toList();

                final finishedMatches =
                    matches.where((m) => m.isFinished).toList();

                return TabBarView(
                  children: [
                    _MatchColumn(
                        title: 'Home',
                        color: Colors.green,
                        matches: homeMatches),
                    _MatchColumn(
                        title: 'Away',
                        color: Colors.orange,
                        matches: awayMatches),
                    _ResultColumn(
                        title: 'Hasil',
                        color: Colors.blue,
                        matches: finishedMatches),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchColumn extends StatelessWidget {
  final String title;
  final Color color;
  final List<Match> matches;

  const _MatchColumn({
    required this.title,
    required this.color,
    required this.matches,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            color: color.withOpacity(0.15),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: matches.length,
              itemBuilder: (context, index) {
                final match = matches[index];
                return Padding(
                  padding: const EdgeInsets.all(6),
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${match.homeTeam} vs ${match.awayTeam}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (match.homeScore != null && match.awayScore != null)
                            Text(
                              '${match.homeScore} - ${match.awayScore}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                                color: Colors.green,
                              ),
                            ),
                          const SizedBox(height: 4),
                          Text(
                            match.date,
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            match.stadium,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultColumn extends StatelessWidget {
  final String title;
  final Color color;
  final List<Match> matches;

  const _ResultColumn({
    required this.title,
    required this.color,
    required this.matches,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            color: color.withOpacity(0.15),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: matches.length,
              itemBuilder: (context, index) {
                final match = matches[index];
                return Padding(
                  padding: const EdgeInsets.all(6),
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${match.homeTeam} ${match.homeScore} - ${match.awayScore} ${match.awayTeam}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                match.resultLabel == 'Menang'
                                    ? Icons.arrow_upward
                                    : match.resultLabel == 'Kalah'
                                        ? Icons.arrow_downward
                                        : Icons.remove,
                                size: 14,
                                color: match.resultColor,
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: match.resultColor.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  match.resultLabel,
                                  style: TextStyle(
                                    color: match.resultColor,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
