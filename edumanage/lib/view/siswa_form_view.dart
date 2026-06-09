import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/siswa.dart';
import '../viewmodels/siswa_viewmodel.dart';

class SiswaFormView extends StatefulWidget {
  final Siswa? siswa;

  SiswaFormView({this.siswa});

  @override
  _SiswaFormViewState createState() => _SiswaFormViewState();
}

class _SiswaFormViewState extends State<SiswaFormView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _kelasController;
  late TextEditingController _nisController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.siswa?.nama ?? '');
    _kelasController = TextEditingController(text: widget.siswa?.kelas ?? '');
    _nisController = TextEditingController(text: widget.siswa?.nis ?? '');
  }

  @override
  void dispose() {
    _namaController.dispose();
    _kelasController.dispose();
    _nisController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final siswa = Siswa(
        id: widget.siswa?.id,
        nama: _namaController.text.trim(),
        kelas: _kelasController.text.trim(),
        nis: _nisController.text.trim(),
      );

      final viewModel = Provider.of<SiswaViewModel>(context, listen: false);
      bool success;

      if (widget.siswa == null) {
        success = await viewModel.addSiswa(siswa);
      } else {
        success = await viewModel.updateSiswa(siswa);
      }

      setState(() => _isLoading = false);

      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(widget.siswa == null ? 'Data siswa berhasil ditambahkan.' : 'Data siswa berhasil diperbarui.'),
              backgroundColor: const Color(0xFF00443E),
            ),
          );
          Navigator.pop(context);
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gagal: ${viewModel.errorMessage}'),
              backgroundColor: const Color(0xFFBA1A1A),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.siswa != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: Column(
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
                  Expanded(
                    child: Text(
                      isEditing ? 'Edit Data Siswa' : 'Tambah Siswa Baru',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
                    ),
                  ),
                ],
              ),
            ),

            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Info card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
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
                            Row(
                              children: [
                                const Icon(Icons.person_rounded, color: Color(0xFF6200EE), size: 20),
                                const SizedBox(width: 8),
                                const Text('Data Pribadi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1A1C1C), fontFamily: 'Inter')),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Lengkapi data berikut dengan benar.',
                              style: TextStyle(fontSize: 13, color: Color(0xFF7A7488)),
                            ),
                            const SizedBox(height: 20),
                            _buildField(
                              label: 'Nama Lengkap',
                              controller: _namaController,
                              hint: 'Masukkan nama lengkap siswa',
                              icon: Icons.badge_outlined,
                            ),
                            const SizedBox(height: 16),
                            _buildField(
                              label: 'NISN',
                              controller: _nisController,
                              hint: 'Masukkan 10 digit NISN',
                              icon: Icons.pin_outlined,
                              isNumber: true,
                            ),
                            const SizedBox(height: 16),
                            _buildField(
                              label: 'Kelas',
                              controller: _kelasController,
                              hint: 'Contoh: 10 IPA 1',
                              icon: Icons.class_outlined,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                side: const BorderSide(color: Color(0xFFCBC3D9)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Batal', style: TextStyle(color: Color(0xFF7A7488), fontWeight: FontWeight.w600, fontSize: 14)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton.icon(
                              onPressed: _isLoading ? null : _submit,
                              icon: _isLoading
                                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                  : const Icon(Icons.save_rounded, size: 18, color: Colors.white),
                              label: Text(
                                isEditing ? 'Simpan Perubahan' : 'Tambah Siswa',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6200EE),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                elevation: 0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isNumber = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF494456), fontFamily: 'Inter'),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          style: const TextStyle(fontSize: 14, color: Color(0xFF1A1C1C), fontFamily: 'Inter'),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFFCBC3D9), fontSize: 14),
            prefixIcon: Icon(icon, size: 20, color: const Color(0xFF7A7488)),
            filled: true,
            fillColor: const Color(0xFFF9F9F9),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE8E8E8)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF6200EE), width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFBA1A1A)),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFBA1A1A), width: 2),
            ),
          ),
          validator: (value) => value == null || value.trim().isEmpty ? 'Wajib diisi' : null,
        ),
      ],
    );
  }
}
