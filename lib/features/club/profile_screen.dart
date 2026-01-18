import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // =====================
            // HERO HEADER (IMAGE + OVERLAY)
            // =====================
            SizedBox(
              height: 260,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // =====================
                  // BACKGROUND IMAGE + COLOR FILTER
                  // =====================
                  ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      const Color(0xFF1E3A8A).withOpacity(0.8),
                      BlendMode.multiply,
                    ),
                    child: Image.asset(
                      'assets/images/pictures/arema.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),

                  // =====================
                  // GRADIENT OVERLAY
                  // =====================
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.65),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),

                  // =====================
                  // CONTENT
                  // =====================
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: const [
                        Text(
                          'AREMA FC',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Singo Edan • Malang',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // =====================
            // INFO UTAMA
            // =====================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                splashColor: const Color(0xFF1E3A8A).withOpacity(0.08),
                onTap: () {},
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: const [
                        _InfoRow(
                          icon: Icons.calendar_today,
                          label: 'Tahun Berdiri',
                          value: '1987',
                        ),
                        Divider(),
                        _InfoRow(
                          icon: Icons.stadium,
                          label: 'Stadion',
                          value: 'Kanjuruhan',
                        ),
                        Divider(),
                        _InfoRow(
                          icon: Icons.person,
                          label: 'Pelatih Kepala',
                          value: 'Marcos Vinicus Santos Goncalves',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // =====================
            // STATISTIK KLUB
            // =====================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Text(
                'Statistik Klub',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _AnimatedStatItem(label: 'Juara', value: '18'),
                  _AnimatedStatItem(label: 'Musim', value: '35+'),
                  _AnimatedStatItem(label: 'Aremania', value: 'Fanbase'),
                ],
              ),
            ),

            // =====================
            // PRESTASI UTAMA
            // =====================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Text(
                'Prestasi Utama',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Prestasi Utama',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      _AnimatedAchievementItem('Juara Copa Indonesia', '2005'),
                      _AnimatedAchievementItem('Juara ISL', '2009–2010'),
                      _AnimatedAchievementItem('Piala Presiden', '2017'),
                    ],
                  ),
                ),
              ),
            ),
            // =====================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ExpansionTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text(
                    'Tentang Klub',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Text(
                        'Arema FC adalah klub sepak bola profesional asal Kota Malang, Provinsi Jawa Timur, '
                        'yang telah menjadi salah satu ikon paling kuat dalam sejarah sepak bola Indonesia. '
                        'Klub ini dikenal luas dengan julukan Singo Edan, simbol karakter permainan yang '
                        'agresif, penuh semangat juang, dan pantang menyerah.\n\n'
                        'Arema FC memiliki basis pendukung besar yang dikenal sebagai Aremania dan Aremanita, '
                        'yang tersebar di berbagai daerah di Indonesia. Loyalitas suporter ini menjadi '
                        'identitas kuat klub dan berperan besar dalam membangun atmosfer pertandingan.\n\n'
                        'Dalam sejarahnya, Arema FC telah meraih berbagai prestasi nasional dan menjadi '
                        'wadah berkembangnya banyak pemain berbakat. Klub ini bukan sekadar tim sepak bola, '
                        'melainkan representasi kebanggaan masyarakat Malang Raya.',
                        textAlign: TextAlign.justify,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// =====================
// COMPONENTS
// =====================

class _AnimatedCard extends StatefulWidget {
  final Widget child;

  const _AnimatedCard({required this.child});

  @override
  State<_AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<_AnimatedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTapDown: (_) => _controller.forward(),
        onTapUp: (_) => _controller.reverse(),
        onTapCancel: () => _controller.reverse(),
        child: ScaleTransition(scale: _scaleAnimation, child: widget.child),
      ),
    );
  }
}

class _AnimatedStatItem extends StatefulWidget {
  final String label;
  final String value;

  const _AnimatedStatItem({required this.label, required this.value});

  @override
  State<_AnimatedStatItem> createState() => _AnimatedStatItemState();
}

class _AnimatedStatItemState extends State<_AnimatedStatItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.08,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Column(
          children: [
            Text(
              widget.value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(widget.label, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _AnimatedAchievementItem extends StatefulWidget {
  final String title;
  final String year;

  const _AnimatedAchievementItem(this.title, this.year);

  @override
  State<_AnimatedAchievementItem> createState() =>
      _AnimatedAchievementItemState();
}

class _AnimatedAchievementItemState extends State<_AnimatedAchievementItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.06,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              const Icon(Icons.emoji_events, color: Colors.amber),
              const SizedBox(width: 12),
              Expanded(child: Text(widget.title)),
              Text(widget.year),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey),
        const SizedBox(width: 12),
        Expanded(child: Text(label)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}
