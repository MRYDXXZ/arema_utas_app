import 'package:flutter/material.dart';

class AchievementScreen extends StatelessWidget {
  const AchievementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prestasi')),
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _SectionHeader(
              title: 'Prestasi Klub',
              subtitle: 'Pencapaian Arema FC di berbagai kompetisi',
            ),

            SizedBox(height: 16),

            _AchievementCard(
              competition: 'Galatama',
              championYears: ['1992–1993'],
            ),

            _AchievementCard(
              competition: 'Divisi Satu Liga Indonesia',
              championYears: ['2004'],
            ),

            _AchievementCard(
              competition: 'Indonesia Super League (ISL)',
              championYears: ['2009–2010'],
              runnerUpYears: ['2010–2011', '2013'],
            ),

            _AchievementCard(
              competition: 'Piala Indonesia',
              championYears: ['2005', '2006'],
              runnerUpYears: ['2010'],
            ),

            _AchievementCard(
              competition: 'Piala Presiden',
              championYears: ['2017', '2019', '2022', '2024'],
              highlight: true,
            ),

            _AchievementCard(
              competition: 'Piala Gubernur Jawa Timur',
              championYears: ['2013'],
              runnerUpYears: ['2008', '2012'],
            ),

            _AchievementCard(
              competition: 'Piala Menpora',
              championYears: ['2013'],
            ),

            _AchievementCard(
              competition: 'Inter Island Cup',
              championYears: ['2014/2015'],
            ),

            _AchievementCard(
              competition: 'Bali Island Cup',
              championYears: ['2015', '2016'],
            ),

            _AchievementCard(
              competition: 'Piala Bhayangkara',
              championYears: ['2016', '2017'],
            ),

            _AchievementCard(
              competition: 'Trofeo Persija',
              championYears: ['2013', '2015'],
            ),

            _AchievementCard(competition: 'SCM Cup', championYears: ['2015']),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeader({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

class _AchievementCard extends StatefulWidget {
  final String competition;
  final List<String> championYears;
  final List<String>? runnerUpYears;
  final bool highlight;

  const _AchievementCard({
    required this.competition,
    required this.championYears,
    this.runnerUpYears,
    this.highlight = false,
  });

  @override
  State<_AchievementCard> createState() => _AchievementCardState();
}

class _AchievementCardState extends State<_AchievementCard> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          builder: (context) {
            return _AchievementAnimationModal(
              competition: widget.competition,
              championYears: widget.championYears,
            );
          },
        );
      },
      child: Card(
        elevation: widget.highlight ? 4 : 2,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.emoji_events,
                    color: widget.highlight ? Colors.amber : Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.competition,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: widget.highlight ? const Color(0xFF1E3A8A) : Colors.black,
                      ),
                    ),
                  ),
                  if (widget.highlight)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Highlight',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 12),
              Text(
                'Juara:',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.green.shade700,
                ),
              ),
              const SizedBox(height: 4),
              Text(widget.championYears.join(', ')),

              if (widget.runnerUpYears != null) ...[
                const SizedBox(height: 10),
                Text(
                  'Runner-up:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.orange.shade700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(widget.runnerUpYears!.join(', ')),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ...existing code...

class _AchievementAnimationModal extends StatefulWidget {
  final String competition;
  final List<String> championYears;

  const _AchievementAnimationModal({
    required this.competition,
    required this.championYears,
  });

  @override
  State<_AchievementAnimationModal> createState() => _AchievementAnimationModalState();
}

class _AchievementAnimationModalState extends State<_AchievementAnimationModal> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _rotationAnim = Tween<double>(begin: 0, end: 2 * 3.1416).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.competition,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          SizedBox(height: 16),
          AnimatedBuilder(
            animation: _rotationAnim,
            builder: (context, child) {
              return Transform.rotate(
                angle: _rotationAnim.value,
                child: Icon(
                  Icons.emoji_events,
                  size: 64,
                  color: Colors.amber,
                ),
              );
            },
          ),
          SizedBox(height: 16),
          Text(
            'Juara: ${widget.championYears.join(', ')}',
            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.green.shade700, fontSize: 16),
          ),
          SizedBox(height: 24),
          // Simple confetti effect
          SizedBox(
            height: 40,
            child: Stack(
              children: List.generate(12, (i) {
                final colors = [const Color.fromARGB(255, 0, 119, 255), const Color.fromARGB(255, 66, 129, 181), const Color.fromARGB(255, 7, 28, 96), const Color.fromARGB(255, 255, 255, 255), const Color.fromARGB(255, 18, 29, 189), const Color.fromARGB(255, 255, 255, 255)];
                return Positioned(
                  left: (i * 24) % MediaQuery.of(context).size.width,
                  top: (i % 2 == 0) ? 0 : 20,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: colors[i % colors.length],
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }),
            ),
          ),
          SizedBox(height: 8),
          Text('CHAMPIONSSSS!', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber)),
        ],
      ),
    );
  }
}
