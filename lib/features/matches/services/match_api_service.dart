import '../models/match.dart';

class MatchApiService {
  Future<List<Match>> fetchMatches() async {
    return [

      // =========================
      // MUSIM 2025 – PERTANDINGAN AWAL
      // =========================

      Match(
        date: '11.08.2025',
        homeTeam: 'Arema FC',
        awayTeam: 'PSBS Biak',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 4,
        awayScore: 1,
      ),

      Match(
        date: '16.08.2025',
        homeTeam: 'PSIM Yogyakarta',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Mandala Krida',
        homeScore: 1,
        awayScore: 1,
      ),

      Match(
        date: '22.08.2025',
        homeTeam: 'Arema FC',
        awayTeam: 'FC Bhayangkara',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 2,
        awayScore: 1,
      ),

      Match(
        date: '30.08.2025',
        homeTeam: 'Persijap Jepara',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Gelora Bumi Kartini',
        homeScore: 0,
        awayScore: 0,
      ),

      // =========================
      // SEPTEMBER 2025
      // =========================

      Match(
        date: '13.09.2025',
        homeTeam: 'Arema FC',
        awayTeam: 'Dewa United',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 1,
        awayScore: 2,
      ),

      Match(
        date: '22.09.2025',
        homeTeam: 'Arema FC',
        awayTeam: 'Persib Bandung',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 1,
        awayScore: 2,
      ),

      Match(
        date: '28.09.2025',
        homeTeam: 'Persis Solo',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Manahan',
        homeScore: 2,
        awayScore: 2,
      ),

      // =========================
      // OKTOBER 2025
      // =========================

      Match(
        date: '19.10.2025',
        homeTeam: 'PSM Makassar',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Gelora BJ Habibie',
        homeScore: 1,
        awayScore: 2,
      ),

      Match(
        date: '26.10.2025',
        homeTeam: 'Arema FC',
        awayTeam: 'Borneo FC',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 2,
        awayScore: 3,
      ),

      Match(
        date: '03.11.2025',
        homeTeam: 'Semen Padang',
        awayTeam: 'Arema FC',
        stadium: 'Stadion H. Agus Salim',
        homeScore: 1,
        awayScore: 2,
      ),

       // =========================
      // NOVEMBER 2025 
      // =========================

      Match(
        date: '08.11.2025',
        homeTeam: 'Arema FC',
        awayTeam: 'Persija Jakarta',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 1,
        awayScore: 2,
      ),

      Match(
        date: '22.11.2025',
        homeTeam: 'Persebaya',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Gelora Bung Tomo',
        homeScore: 1,
        awayScore: 1,
      ),

      Match(
        date: '29.11.2025',
        homeTeam: 'Malut United',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Gelora Kie Raha',
        homeScore: 1,
        awayScore: 1,
      ),

      // =========================
      // DESEMBER 2025
      // =========================

      Match(
        date: '23.12.2025',
        homeTeam: 'Arema FC',
        awayTeam: 'Madura United',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 2,
        awayScore: 2,
      ),

      Match(
        date: '30.12.2025',
        homeTeam: 'Arema FC',
        awayTeam: 'Persita',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 0,
        awayScore: 1,
      ),

      // =========================
      // JANUARI 2026
      // =========================

      Match(
        date: '04.01.2026',
        homeTeam: 'Bali United',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Kapten I Wayan Dipta',
        homeScore: 1,
        awayScore: 0,
      ),

      Match(
        date: '11.01.2026',
        homeTeam: 'Arema FC',
        awayTeam: 'Persik Kediri',
        stadium: 'Stadion Kanjuruhan',
        homeScore: 2,
        awayScore: 1,
      ),

      // =========================
      // JANUARI 2026 (UPCOMING)
      // =========================

      Match(
        date: '26.01.2026 19:00',
        homeTeam: 'Dewa United',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Indomilk Arena',
      ),

      // =========================
      // FEBRUARI 2026
      // =========================

      Match(
        date: '02.02.2026 15:30',
        homeTeam: 'Arema FC',
        awayTeam: 'Persijap Jepara',
        stadium: 'Stadion Kanjuruhan',
      ),

      Match(
        date: '08.02.2026 19:00',
        homeTeam: 'Persija Jakarta',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Gelora Bung Karno',
      ),

      Match(
        date: '15.02.2026 15:30',
        homeTeam: 'Arema FC',
        awayTeam: 'Semen Padang',
        stadium: 'Stadion Kanjuruhan',
      ),

      Match(
        date: '21.02.2026 20:30',
        homeTeam: 'Madura United',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Gelora Bangkalan',
      ),

      Match(
        date: '26.02.2026 20:30',
        homeTeam: 'Borneo FC',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Segiri',
      ),

      // =========================
      // MARET 2026
      // =========================

      Match(
        date: '06.03.2026 20:30',
        homeTeam: 'Arema FC',
        awayTeam: 'Bali United',
        stadium: 'Stadion Kanjuruhan',
      ),

      Match(
        date: '10.03.2026 20:30',
        homeTeam: 'FC Bhayangkara',
        awayTeam: 'Arema FC',
        stadium: 'Stadion PTIK',
      ),

      // =========================
      // APRIL 2026
      // =========================

      Match(
        date: '03.04.2026 15:30',
        homeTeam: 'Arema FC',
        awayTeam: 'Malut United',
        stadium: 'Stadion Kanjuruhan',
      ),

      Match(
        date: '10.04.2026 19:00',
        homeTeam: 'Persita',
        awayTeam: 'Arema FC',
        stadium: 'Indomilk Arena',
      ),

      Match(
        date: '18.04.2026 15:30',
        homeTeam: 'Arema FC',
        awayTeam: 'Persis Solo',
        stadium: 'Stadion Kanjuruhan',
      ),

      Match(
        date: '24.04.2026 19:00',
        homeTeam: 'Persib Bandung',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Gelora Bandung Lautan Api',
      ),

      Match(
        date: '28.04.2026 15:30',
        homeTeam: 'Arema FC',
        awayTeam: 'Persebaya',
        stadium: 'Stadion Kanjuruhan',
      ),

      // =========================
      // MEI 2026
      // =========================

      Match(
        date: '03.05.2026 15:30',
        homeTeam: 'Persik Kediri',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Brawijaya',
      ),

      Match(
        date: '09.05.2026 15:30',
        homeTeam: 'Arema FC',
        awayTeam: 'PSM Makassar',
        stadium: 'Stadion Kanjuruhan',
      ),

      Match(
        date: '15.05.2026 19:00',
        homeTeam: 'PSBS Biak',
        awayTeam: 'Arema FC',
        stadium: 'Stadion Cenderawasih',
      ),

      Match(
        date: '23.05.2026 19:00',
        homeTeam: 'Arema FC',
        awayTeam: 'PSIM Yogyakarta',
        stadium: 'Stadion Kanjuruhan',
      ),

    ];
  }
}