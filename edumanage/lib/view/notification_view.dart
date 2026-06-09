import 'package:flutter/material.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Siswa Baru Ditambahkan',
        'desc': 'Data Budi Santoso telah berhasil ditambahkan.',
        'time': '5 mnt yang lalu',
        'icon': Icons.person_add_rounded,
        'color': const Color(0xFF6200EE),
      },
      {
        'title': 'Peringatan Absensi',
        'desc': '3 Siswa memiliki riwayat alfa lebih dari 3 kali minggu ini.',
        'time': '1 jam yang lalu',
        'icon': Icons.warning_rounded,
        'color': const Color(0xFFBA1A1A),
      },
      {
        'title': 'Pembaruan Sistem',
        'desc': 'Versi terbaru aplikasi Edumanage telah tersedia.',
        'time': 'Kemarin',
        'icon': Icons.system_update_rounded,
        'color': const Color(0xFF00443E),
      },
    ];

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
                    child: const Icon(Icons.notifications_rounded, color: Color(0xFF6200EE), size: 24),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Notifikasi',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF6200EE), fontFamily: 'Inter'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final notif = notifications[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 4)),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: (notif['color'] as Color).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(notif['icon'], color: notif['color'], size: 20),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notif['title'],
                                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                notif['desc'],
                                style: const TextStyle(fontSize: 13, color: Color(0xFF7A7488), fontFamily: 'Inter'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          notif['time'],
                          style: const TextStyle(fontSize: 11, color: Color(0xFFCBC3D9), fontFamily: 'Inter'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
