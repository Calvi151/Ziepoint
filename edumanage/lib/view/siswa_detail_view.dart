import 'package:flutter/material.dart';
import '../models/siswa.dart';

class SiswaDetailView extends StatelessWidget {
  final Siswa siswa;

  const SiswaDetailView({super.key, required this.siswa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                color: Colors.white,
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F3F3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.arrow_back, color: Color(0xFF494456), size: 20),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Profil Siswa',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3F3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.edit_outlined, color: Color(0xFF6200EE), size: 20),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Header Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Avatar
                          Container(
                            width: 80,
                            height: 80,
                            decoration: const BoxDecoration(
                              color: Color(0xFFEDE7F6),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                siswa.nama.isNotEmpty ? siswa.nama[0].toUpperCase() : '?',
                                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: Color(0xFF6200EE)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            siswa.nama,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEDE7F6),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                                child: Text(
                                  'Kelas ${siswa.kelas}',
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF6200EE)),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8F5E9),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                                child: const Text(
                                  'Aktif',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF2E7D32)),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'NIS: ${siswa.nis}',
                            style: const TextStyle(fontSize: 13, color: Color(0xFF7A7488)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Personal Info
                    _buildSectionCard(
                      icon: Icons.person_rounded,
                      title: 'Personal Info',
                      children: [
                        _buildInfoRow('Tanggal Lahir', '14 Oktober 2006'),
                        _buildDivider(),
                        _buildInfoRow('Alamat', 'Jl. Merdeka Raya No. 45, Jakarta Selatan'),
                        _buildDivider(),
                        _buildInfoRow('Kontak Darurat', 'Bp. Siswa (Ayah)\n+62 812-3456-7890'),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Attendance
                    _buildSectionCard(
                      icon: Icons.calendar_today_rounded,
                      title: 'Attendance',
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _buildStatBox('Hadir', '164', 'hari', const Color(0xFF00443E)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatBox('Tidak Hadir', '8', 'hari', const Color(0xFFBA1A1A)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Progress bar
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Tingkat Kehadiran', style: TextStyle(fontSize: 12, color: Color(0xFF7A7488))),
                                const Text('95.3%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF00443E))),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: const LinearProgressIndicator(
                                value: 0.953,
                                backgroundColor: Color(0xFFE8E8E8),
                                color: Color(0xFF00443E),
                                minHeight: 6,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Achievements
                    _buildSectionCard(
                      icon: Icons.workspace_premium_rounded,
                      title: 'Achievements',
                      children: [
                        _buildAchievement('Science Olympiad', 'Gold Medalist - Regional', Icons.emoji_events, const Color(0xFFFF8F00)),
                        const SizedBox(height: 12),
                        _buildAchievement('Art Exhibition', 'Featured Contributor', Icons.palette, const Color(0xFF6200EE)),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Current Semester Grades
                    _buildSectionCard(
                      icon: Icons.school_rounded,
                      title: 'Current Semester Grades',
                      children: [
                        _buildGradeRow('Matematika', 'A', 92),
                        const SizedBox(height: 10),
                        _buildGradeRow('B. Indonesia', 'A-', 88),
                        const SizedBox(height: 10),
                        _buildGradeRow('B. Inggris', 'B+', 85),
                        const SizedBox(height: 10),
                        _buildGradeRow('Fisika', 'A', 95),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({required IconData icon, required String title, required List<Widget> children}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Row(
              children: [
                Icon(icon, color: const Color(0xFF6200EE), size: 20),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1A1C1C), fontFamily: 'Inter')),
              ],
            ),
          ),
          Container(height: 1, color: const Color(0xFFE8E8E8)),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF7A7488), fontFamily: 'Inter')),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF1A1C1C), fontFamily: 'Inter')),
      ],
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Container(height: 1, color: const Color(0xFFF3F3F3)),
    );
  }

  Widget _buildStatBox(String label, String value, String unit, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF7A7488))),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: color, fontFamily: 'Inter')),
              const SizedBox(width: 4),
              Text(unit, style: const TextStyle(fontSize: 12, color: Color(0xFF7A7488))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAchievement(String title, String subtitle, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1C1C))),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF7A7488))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGradeRow(String subject, String grade, int score) {
    return Row(
      children: [
        Expanded(
          child: Text(subject, style: const TextStyle(fontSize: 14, color: Color(0xFF1A1C1C), fontFamily: 'Inter')),
        ),
        Container(
          width: 36,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFEDE7F6),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(grade, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF6200EE))),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 100,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: score / 100.0,
              backgroundColor: const Color(0xFFE8E8E8),
              color: const Color(0xFF6200EE),
              minHeight: 6,
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 24,
          child: Text(
            '$score',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF7A7488)),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
