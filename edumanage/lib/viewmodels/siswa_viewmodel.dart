import 'package:flutter/material.dart';
import '../models/siswa.dart';
import '../services/api_service.dart';

class SiswaViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Siswa> _siswaList = [];
  List<Siswa> get siswaList => _siswaList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> fetchSiswa() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _siswaList = await _apiService.getSiswa();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addSiswa(Siswa siswa) async {
    try {
      await _apiService.addSiswa(siswa);
      await fetchSiswa();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateSiswa(Siswa siswa) async {
    try {
      await _apiService.updateSiswa(siswa);
      await fetchSiswa();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteSiswa(int id) async {
    try {
      await _apiService.deleteSiswa(id);
      await fetchSiswa();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}
