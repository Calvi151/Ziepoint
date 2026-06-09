import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/siswa.dart';

class ApiService {
  late final Dio _dio;
  
  ApiService() {
    String baseUrl = "http://localhost:3000";
    if (!kIsWeb && Platform.isAndroid) {
      baseUrl = "http://10.0.2.2:3000";
    }
    _dio = Dio(BaseOptions(baseUrl: baseUrl));
  }

  Future<List<Siswa>> getSiswa() async {
    try {
      final response = await _dio.get('/siswa');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Siswa.fromJson(json)).toList();
      }
      throw Exception('Failed to load data');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> addSiswa(Siswa siswa) async {
    try {
      await _dio.post('/siswa', data: siswa.toJson());
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> updateSiswa(Siswa siswa) async {
    try {
      await _dio.put('/siswa/${siswa.id}', data: siswa.toJson());
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> deleteSiswa(int id) async {
    try {
      await _dio.delete('/siswa/$id');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
