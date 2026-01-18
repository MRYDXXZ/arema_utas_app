import 'package:flutter/material.dart';
import 'player.dart';
import 'player_data.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  String selectedPosition = 'ALL';

  String flagAsset(String code) {
    switch (code) {
      case 'id':
        return 'assets/images/pictures/indonesia.jpeg';
      case 'br':
        return 'assets/images/pictures/brazil.jpeg';
      case 'co':
        return 'assets/images/pictures/colombia.jpeg';
      default:
        return 'assets/images/pictures/indonesia.jpeg'; // fallback
    }
  }

  void _showPlayerDetail(BuildContext context, Player player) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(player.image),
              ),
              const SizedBox(height: 12),
              Text(
                player.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    player.position,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(width: 8),
                  Image.asset(
                    flagAsset(player.countryCode),
                    width: 28,
                    height: 20,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Nomor Punggung: ${player.number}',
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> positions = ['ALL', 'GK', 'DF', 'MF', 'FW'];
    final filteredPlayers = selectedPosition == 'ALL'
        ? players
        : players.where((p) => p.position == selectedPosition).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Skuad Pemain')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: positions.map((pos) {
                  final isSelected = selectedPosition == pos;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(pos == 'ALL' ? 'Semua' : pos),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() {
                          selectedPosition = pos;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredPlayers.length,
              itemBuilder: (context, index) {
                final player = filteredPlayers[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _showPlayerDetail(context, player),
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundImage: AssetImage(player.image),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    player.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        player.position,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Image.asset(
                                        flagAsset(player.countryCode),
                                        width: 24,
                                        height: 16,
                                        fit: BoxFit.cover,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '#${player.number}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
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
