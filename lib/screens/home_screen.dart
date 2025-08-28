// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecopal/providers/habit_provider.dart';
import 'package:ecopal/models/habit.dart';

// Import halaman-halaman lain
import 'package:ecopal/screens/challenge_screen.dart';
import 'package:ecopal/screens/tips_screen.dart';
import 'package:ecopal/screens/community_map_screen.dart';

// Import providers tambahan untuk poin
import 'package:ecopal/providers/challenge_provider.dart'; // <<< TAMBAHKAN INI

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    _HabitListContent(),
    ChallengeScreen(),
    TipsScreen(),
    CommunityMapScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showAddHabitDialog(BuildContext context) {
    String? newHabitName;
    String? newHabitDescription;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Kebiasaan Baru'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Nama Kebiasaan',
                hintText: 'Misal: Bawa Tas Belanja Sendiri',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                newHabitName = value;
              },
            ),
            const SizedBox(height: 15),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                hintText: 'Contoh: Kurangi penggunaan plastik sekali pakai.',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                newHabitDescription = value;
              },
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (newHabitName != null && newHabitName!.isNotEmpty) {
                Provider.of<HabitProvider>(context, listen: false).addHabit(
                  newHabitName!,
                  newHabitDescription ?? '',
                );
                Navigator.of(ctx).pop();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Nama kebiasaan tidak boleh kosong!')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Tambah', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'EcoPal Dashboard' : _getAppBarTitle(_selectedIndex)),
        centerTitle: true,
        backgroundColor: Colors.green[700],
        elevation: 0,
      ),
      body: _selectedIndex == 0 // Jika di halaman Dashboard, tampilkan Column dengan Summary dan List
          ? Column(
              children: [
                const _DashboardSummary(), // <<< TAMBAH WIDGET INI
                Expanded(
                  child: _widgetOptions.elementAt(_selectedIndex), // Konten daftar kebiasaan
                ),
              ],
            )
          : _widgetOptions.elementAt(_selectedIndex), // Untuk halaman lain, langsung tampilkan widgetnya
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                _showAddHabitDialog(context);
              },
              backgroundColor: Colors.green,
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Tantangan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb_outline),
            label: 'Tips',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Komunitas',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green[800],
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  String _getAppBarTitle(int index) {
    switch (index) {
      case 1:
        return 'Tantangan EcoPal';
      case 2:
        return 'Tips EcoPal';
      case 3:
        return 'Komunitas & Peta';
      default:
        return 'EcoPal Dashboard';
    }
  }
}

// Widget baru untuk Ringkasan Dashboard
class _DashboardSummary extends StatelessWidget {
  const _DashboardSummary({super.key});

  @override
  Widget build(BuildContext context) {
    // Menggunakan Consumer untuk mengambil data dari kedua provider
    return Consumer2<HabitProvider, ChallengeProvider>(
      builder: (context, habitProvider, challengeProvider, child) {
        final int completedHabitsToday = habitProvider.completedHabitsToday;
        final int totalHabitPoints = habitProvider.totalHabitPoints;
        final int totalChallengePoints = challengeProvider.totalChallengePoints;
        final int grandTotalPoints = totalHabitPoints + totalChallengePoints;

        return Container(
          padding: const EdgeInsets.all(16.0),
          margin: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.green[100],
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, EcoPal!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _SummaryItem(
                    icon: Icons.check_circle_outline,
                    value: '$completedHabitsToday',
                    label: 'Kebiasaan Selesai Hari Ini',
                    color: Colors.green,
                  ),
                  _SummaryItem(
                    icon: Icons.star,
                    value: '$grandTotalPoints',
                    label: 'Total Poin EcoPal',
                    color: Colors.amber,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Terus jaga bumi kita!',
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.green[600],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Widget pembantu untuk item ringkasan
class _SummaryItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _SummaryItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 30, color: color),
        const SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}


// Konten daftar kebiasaan (tidak ada perubahan signifikan di sini, hanya dipindahkan)
class _HabitListContent extends StatelessWidget {
  const _HabitListContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HabitProvider>(
      builder: (context, habitProvider, child) {
        final List<Habit> habits = habitProvider.habits;

        if (habits.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.eco,
                  size: 80,
                  color: Colors.green,
                ),
                SizedBox(height: 20),
                Text(
                  'Belum ada kebiasaan tercatat.',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  'Yuk, mulai tambahkan kebiasaan ramah lingkunganmu!',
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
          itemCount: habits.length,
          itemBuilder: (context, index) {
            final habit = habits[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              elevation: 2,
              child: ListTile(
                leading: Checkbox(
                  value: habit.isCompleted,
                  onChanged: (bool? newValue) {
                    habitProvider.toggleHabitCompletion(habit.id);
                  },
                  activeColor: Colors.green,
                ),
                title: Text(
                  habit.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: habit.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: habit.isCompleted ? Colors.grey : Colors.black87,
                  ),
                ),
                subtitle: Text(
                  habit.description,
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: habit.isCompleted ? Colors.grey[600] : Colors.grey[700],
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () {
                    habitProvider.deleteHabit(habit.id);
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}