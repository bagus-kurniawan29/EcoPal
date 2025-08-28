// lib/services/api_service.dart

import 'dart:convert'; // Untuk simulasi JSON
import 'package:flutter/material.dart'; // Hanya untuk debugPrint

class ApiService {
  // Simulasi base URL API
  static const String _baseUrl = 'https://api.ecopal.com';

  // Contoh method untuk mengambil data
  Future<Map<String, dynamic>> fetchData(String endpoint) async {
    debugPrint('Mengambil data dari: $_baseUrl/$endpoint');
    // Di sini akan ada HTTP request sungguhan (misal pakai package 'http' atau 'dio')
    await Future.delayed(const Duration(seconds: 1)); // Simulasi delay jaringan

    // Mengembalikan data dummy untuk tujuan demo
    return {
      'status': 'success',
      'message': 'Data dari $endpoint berhasil diambil (simulasi).',
      'data': [
        {'id': 'd1', 'value': 'dummy_data_1'},
        {'id': 'd2', 'value': 'dummy_data_2'},
      ],
    };
  }

  // Contoh method untuk mengirim data
  Future<Map<String, dynamic>> postData(String endpoint, Map<String, dynamic> data) async {
    debugPrint('Mengirim data ke: $_baseUrl/$endpoint');
    debugPrint('Data yang dikirim: ${jsonEncode(data)}');
    // Di sini akan ada HTTP POST request sungguhan
    await Future.delayed(const Duration(seconds: 1)); // Simulasi delay jaringan

    // Mengembalikan respon dummy
    return {
      'status': 'success',
      'message': 'Data ke $endpoint berhasil dikirim (simulasi).',
      'received_data': data,
    };
  }

  // Anda bisa menambahkan method lain seperti putData, deleteData, dll.
}