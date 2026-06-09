import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              color: Colors.white,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE7F6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.account_circle_rounded, color: Color(0xFF6200EE), size: 24),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Profil Admin',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF6200EE), fontFamily: 'Inter'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Profile Card
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFEDE7F6),
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 4)),
                      ],
                      image: const DecorationImage(
                        image: NetworkImage('https://lh3.googleusercontent.com/a/default-user'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Administrator',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'admin@smakzie.sch.id',
                    style: TextStyle(fontSize: 14, color: Color(0xFF7A7488), fontFamily: 'Inter'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Menu Items
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                ),
                child: Column(
                  children: [
                    _buildMenuTile(Icons.person_outline_rounded, 'Edit Profil', () {}),
                    const Divider(height: 24, color: Color(0xFFF0F0F0)),
                    _buildMenuTile(Icons.settings_outlined, 'Pengaturan Aplikasi', () {}),
                    const Divider(height: 24, color: Color(0xFFF0F0F0)),
                    _buildMenuTile(Icons.help_outline_rounded, 'Bantuan & Dukungan', () {}),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.logout_rounded, size: 20, color: Colors.white),
                        label: const Text('Keluar', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBA1A1A),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Color(0xFFF9F9F9),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF5B5E68), size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFCBC3D9), size: 24),
        ],
      ),
    );
  }
}
