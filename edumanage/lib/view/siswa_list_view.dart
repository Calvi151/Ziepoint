import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/siswa_viewmodel.dart';
import 'siswa_detail_view.dart';
import 'siswa_form_view.dart';

class SiswaListView extends StatefulWidget {
  @override
  _SiswaListViewState createState() => _SiswaListViewState();
}

class _SiswaListViewState extends State<SiswaListView> {
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SiswaViewModel>(context, listen: false).fetchSiswa();
    });
  }

  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Hapus Data Siswa?',
          style: TextStyle(color: Color(0xFFBA1A1A), fontFamily: 'Inter', fontWeight: FontWeight.w600),
        ),
        content: const Text(
          'Tindakan ini tidak dapat dibatalkan. Data siswa akan dihapus secara permanen.',
          style: TextStyle(fontFamily: 'Inter', color: Color(0xFF494456)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal', style: TextStyle(color: Color(0xFF7A7488), fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFBA1A1A),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            onPressed: () async {
              Navigator.pop(context);
              bool success = await Provider.of<SiswaViewModel>(context, listen: false).deleteSiswa(id);
              if (success && mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Data siswa berhasil dihapus.'), backgroundColor: Color(0xFF00443E)),
                );
              }
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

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
                    child: const Icon(Icons.school_rounded, color: Color(0xFF6200EE), size: 24),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Edumanage',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF6200EE), fontFamily: 'Inter'),
                    ),
                  ),
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage('https://lh3.googleusercontent.com/a/default-user'),
                  ),
                ],
              ),
            ),

            // Search & Filter
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Daftar Siswa',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => SiswaFormView()));
                        },
                        icon: const Icon(Icons.add, size: 18, color: Colors.white),
                        label: const Text('Tambah', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6200EE),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Search bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 4)),
                      ],
                    ),
                    child: TextField(
                      onChanged: (value) => setState(() => _searchQuery = value.toLowerCase()),
                      decoration: InputDecoration(
                        hintText: 'Cari nama siswa...',
                        hintStyle: const TextStyle(color: Color(0xFFCBC3D9), fontSize: 14),
                        prefixIcon: const Icon(Icons.search, color: Color(0xFF7A7488)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Student list
            Expanded(
              child: Consumer<SiswaViewModel>(
                builder: (context, viewModel, child) {
                  if (viewModel.isLoading) {
                    return const Center(child: CircularProgressIndicator(color: Color(0xFF6200EE)));
                  }

                  if (viewModel.errorMessage != null) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.wifi_off_rounded, size: 48, color: Color(0xFFBA1A1A)),
                            const SizedBox(height: 16),
                            const Text('Gagal Memuat Data', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1A1C1C))),
                            const SizedBox(height: 8),
                            Text(viewModel.errorMessage!, style: const TextStyle(color: Color(0xFF7A7488), fontSize: 13), textAlign: TextAlign.center),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: () => viewModel.fetchSiswa(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6200EE),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Coba Lagi', style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final filtered = viewModel.siswaList.where((s) => s.nama.toLowerCase().contains(_searchQuery)).toList();

                  if (filtered.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 48, color: Colors.grey.shade400),
                          const SizedBox(height: 12),
                          const Text('Tidak ditemukan', style: TextStyle(color: Color(0xFF7A7488), fontSize: 14)),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final siswa = filtered[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 4)),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => SiswaDetailView(siswa: siswa)));
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  // Avatar with initial
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFEDE7F6),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        siswa.nama.isNotEmpty ? siswa.nama[0].toUpperCase() : '?',
                                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF6200EE)),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  // Info
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          siswa.nama,
                                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 4),
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 4,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFEDE7F6),
                                                borderRadius: BorderRadius.circular(99),
                                              ),
                                              child: Text(
                                                'Kelas ${siswa.kelas}',
                                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF6200EE)),
                                              ),
                                            ),
                                            Text(
                                              'NIS: ${siswa.nis}',
                                              style: const TextStyle(fontSize: 12, color: Color(0xFF7A7488)),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Actions
                                  PopupMenuButton<String>(
                                    icon: const Icon(Icons.more_vert, color: Color(0xFFCBC3D9)),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    onSelected: (value) {
                                      if (value == 'edit') {
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => SiswaFormView(siswa: siswa)));
                                      } else if (value == 'delete') {
                                        _confirmDelete(context, siswa.id!);
                                      }
                                    },
                                    itemBuilder: (BuildContext context) => [
                                      const PopupMenuItem<String>(value: 'edit', child: Text('Edit Data')),
                                      const PopupMenuItem<String>(value: 'delete', child: Text('Hapus', style: TextStyle(color: Color(0xFFBA1A1A)))),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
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
