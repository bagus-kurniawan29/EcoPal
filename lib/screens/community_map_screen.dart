// lib/screens/community_map_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <<< TAMBAHKAN INI
import 'package:ecopal/providers/community_location_provider.dart'; // <<< TAMBAHKAN INI
import 'package:ecopal/models/community_location.dart'; // <<< TAMBAHKAN INI

class CommunityMapScreen extends StatelessWidget {
  const CommunityMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Komunitas & Peta EcoPal'),
        backgroundColor: Colors.green[700],
        elevation: 0,
      ),
      body: Consumer<CommunityLocationProvider>( // Kita pakai Consumer untuk CommunityLocationProvider
        builder: (context, locationProvider, child) {
          final List<CommunityLocation> locations = locationProvider.locations;

          if (locations.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.map,
                    size: 80,
                    color: Colors.blueGrey,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Belum ada data lokasi atau komunitas.',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Temukan pusat daur ulang dan komunitas hijau di sekitarmu!',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: locations.length,
            itemBuilder: (context, index) {
              final location = locations[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8.0),
                elevation: 2,
                color: Colors.white,
                child: ListTile(
                  leading: Icon(
                    location.type == 'Pusat Daur Ulang' ? Icons.recycling : Icons.people,
                    color: Colors.green,
                  ),
                  title: Text(
                    location.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        location.address,
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      if (location.contact != null && location.contact!.isNotEmpty)
                        Text(
                          'Kontak: ${location.contact}',
                          style: const TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      const SizedBox(height: 4),
                      Chip(
                        label: Text(location.type, style: const TextStyle(fontSize: 11)),
                        backgroundColor: Colors.blueGrey[100],
                        labelStyle: TextStyle(color: Colors.blueGrey[800]),
                      ),
                    ],
                  ),
                  isThreeLine: location.contact != null && location.contact!.isNotEmpty, // Biar subtitle bisa 3 baris
                  onTap: () {
                    // TODO: Nanti bisa diintegrasikan dengan Google Maps atau detail halaman
                    print('Lokasi ${location.name} ditekan!');
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}