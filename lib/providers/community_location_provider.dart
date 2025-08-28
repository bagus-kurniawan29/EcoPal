// lib/providers/community_location_provider.dart

import 'package:flutter/material.dart';
import 'package:ecopal/models/community_location.dart'; // Import model CommunityLocation

class CommunityLocationProvider with ChangeNotifier {
  final List<CommunityLocation> _locations = [
    // Data contoh lokasi/komunitas
    CommunityLocation(
      id: 'cl1',
      name: 'Pusat Daur Ulang Jakarta',
      address: 'Jl. Daur Ulang No. 10, Jakarta Pusat',
      type: 'Pusat Daur Ulang',
      contact: '021-123456',
    ),
    CommunityLocation(
      id: 'cl2',
      name: 'Komunitas Hijau Nusantara',
      address: 'Jl. Lingkungan Asri No. 5, Bandung',
      type: 'Komunitas Lingkungan',
      contact: 'komunitashijau@email.com',
    ),
    CommunityLocation(
      id: 'cl3',
      name: 'Taman Edukasi Lingkungan Surabaya',
      address: 'Jl. Pohon Rindang No. 20, Surabaya',
      type: 'Taman Edukasi',
    ),
  ];

  List<CommunityLocation> get locations {
    return [..._locations];
  }

  // Method lain seperti addLocation, deleteLocation bisa ditambahkan nanti
  // Untuk saat ini, kita fokus menampilkan saja.
}