// lib/providers/tip_provider.dart

import 'package:flutter/material.dart';
import 'package:ecopal/models/tip.dart'; // Import model Tip

class TipProvider with ChangeNotifier {
  final List<Tip> _tips = [
    // Data contoh tips
    Tip(
      id: 't1',
      title: 'Hemat Energi di Rumah',
      content: 'Cabut charger dan matikan alat elektronik yang tidak digunakan. Gunakan lampu LED.',
      category: 'Energi',
    ),
    Tip(
      id: 't2',
      title: 'Cara Daur Ulang yang Benar',
      content: 'Pastikan sampah sudah bersih dan kering sebelum didaur ulang. Pisahkan berdasarkan jenisnya (plastik, kertas, kaca).',
      category: 'Daur Ulang',
    ),
    Tip(
      id: 't3',
      title: 'Kurangi Sampah Makanan',
      content: 'Rencanakan belanjaanmu, simpan makanan dengan benar, dan ubah sisa makanan jadi kompos.',
      category: 'Limbah Makanan',
    ),
    Tip(
      id: 't4',
      title: 'Gunakan Transportasi Ramah Lingkungan',
      content: 'Prioritaskan jalan kaki, bersepeda, atau transportasi umum untuk mengurangi emisi karbon.',
      category: 'Transportasi',
    ),
  ];

  List<Tip> get tips {
    return [..._tips];
  }

  // Method lain seperti addTip, deleteTip bisa ditambahkan nanti
  // Untuk saat ini, kita fokus menampilkan saja.
}