import 'package:flutter/material.dart';
import '../data/staff_data.dart';
import '../models/staff.dart';

class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});

  void _showStaffDetail(BuildContext context, Staff staff) {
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
                backgroundColor: Colors.grey.shade200,
                backgroundImage: staff.image.isNotEmpty
                    ? AssetImage(staff.image)
                    : null,
                child: staff.image.isEmpty
                    ? const Icon(Icons.person, size: 40)
                    : null,
              ),
              const SizedBox(height: 12),
              Text(
                staff.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                staff.role,
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staf')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Manajemen Klub'),
            ...managementStaff
                .map(
                  (s) =>
                      _staffCard(s, onTap: () => _showStaffDetail(context, s)),
                )
                .toList(),

            const SizedBox(height: 24),
            _sectionTitle('Tim Pelatih'),
            ...coachingStaff
                .map(
                  (staff) => _staffCard(
                    staff,
                    highlight: staff.role == 'Pelatih Kepala',
                    onTap: () => _showStaffDetail(context, staff),
                  ),
                )
                .toList(),

            const SizedBox(height: 24),
            _sectionTitle('Tim Medis & Performa'),
            ...medicalStaff
                .map(
                  (s) =>
                      _staffCard(s, onTap: () => _showStaffDetail(context, s)),
                )
                .toList(),

            const SizedBox(height: 24),
            _sectionTitle('Operasional & Media'),
            ...operationalStaff
                .map(
                  (s) =>
                      _staffCard(s, onTap: () => _showStaffDetail(context, s)),
                )
                .toList(),
          ],
        ),
      ),
    );
  }
}

Widget _sectionTitle(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  );
}

Widget _staffCard(Staff staff, {bool highlight = false, VoidCallback? onTap}) {
  return InkWell(
    borderRadius: BorderRadius.circular(16),
    onTap: onTap,
    child: Card(
      elevation: highlight ? 4 : 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: highlight ? 36 : 28,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: staff.image.isNotEmpty
                  ? AssetImage(staff.image)
                  : null,
              child: staff.image.isEmpty
                  ? const Icon(Icons.person, size: 32)
                  : null,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  staff.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(staff.role, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
