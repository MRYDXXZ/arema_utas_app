import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MediaScreen extends StatelessWidget {
  const MediaScreen({super.key});

  void _openLink(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Media')),
      backgroundColor: const Color(0xFFF8FAFC),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // =====================
          // NEWS
          // =====================
          const _SectionTitle('Berita Terbaru'),

          _NewsCard(
            title:
                'Meski Berat, Arema FC Relakan Luiz Gustavo Jalani Operasi ACL',
            date: '17 Januari 2026',
            summary:
                'Bek tengah Arema FC, Luiz Gustavo, harus menjalani operasi ACL '
                'dan dipastikan absen hingga akhir musim. Klub memilih '
                'memprioritaskan pemulihan jangka panjang sang pemain.',
            onTap: () {
              // nanti bisa diarahkan ke website resmi
            },
          ),

          _NewsCard(
            title:
                'Tambah Kekuatan Tim Singo Edan, Arema FC Resmi Perkenalkan Gabriel Silva',
            date: '13 Januari 2026',
            summary:
                'Arema FC resmi memperkenalkan winger asal Brasil, Gabriel Silva, '
                'untuk memperkuat sektor sayap menghadapi putaran kedua kompetisi.',
            onTap: () {
              // nanti bisa diarahkan ke website resmi
            },
          ),

          const SizedBox(height: 24),

          // =====================
          // YOUTUBE
          // =====================
          const _SectionTitle('YouTube'),

          _MediaCard(
            imageUrl:
                'https://img.youtube.com/vi/m-NEk3wfGeI/0.jpg',
            title: 'After Match Arema FC',
            subtitle: 'YouTube Official Arema FC',
            onTap: () => _openLink(
              'https://youtu.be/m-NEk3wfGeI',
            ),
          ),

          _MediaCard(
            imageUrl:
                'https://img.youtube.com/vi/mQGgP7IkseE/0.jpg',
            title: 'Regular Training Arema FC',
            subtitle: 'YouTube Official Arema FC',
            onTap: () => _openLink(
              'https://youtu.be/mQGgP7IkseE',
            ),
          ),

          const SizedBox(height: 24),

          // =====================
          // INSTAGRAM
          // =====================
          const _SectionTitle('Instagram'),

          _MediaCard(
            imageUrl:
                'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/Instagram_logo_2016.svg/2048px-Instagram_logo_2016.svg.png',
            title: '@aremafcofficial',
            subtitle: 'Konten matchday & latihan',
            onTap: () => _openLink(
              'https://www.instagram.com/p/DTl1rGfk-5w/',
            ),
          ),

          _MediaCard(
            imageUrl:
                'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/Instagram_logo_2016.svg/2048px-Instagram_logo_2016.svg.png',
            title: '@aremafcofficial',
            subtitle: 'Update tim & aktivitas pemain',
            onTap: () => _openLink(
              'https://www.instagram.com/p/DTP06dgAfED/',
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  final String title;
  final String date;
  final String summary;
  final VoidCallback onTap;

  const _NewsCard({
    required this.title,
    required this.date,
    required this.summary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                date,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Text(
                summary,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MediaCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MediaCard({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.network(
                imageUrl,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
