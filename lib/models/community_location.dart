// lib/models/community_location.dart

class CommunityLocation {
  final String id;
  final String name; // Nama tempat/komunitas
  final String address; // Alamat lengkap
  final String type; // Tipe (misal: "Pusat Daur Ulang", "Komunitas Lingkungan", "Taman Edukasi")
  final String? contact; // Kontak (opsional)

  CommunityLocation({
    required this.id,
    required this.name,
    required this.address,
    required this.type,
    this.contact,
  });
}