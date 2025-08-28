// lib/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:ecopal/screens/home_screen.dart'; // Import HomeScreen untuk navigasi

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller untuk mengambil teks dari TextField
    final TextEditingController _emailController = TextEditingController();
    final TextEditingController _passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Masuk ke EcoPal'),
        centerTitle: true,
        backgroundColor: Colors.green[700],
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Center(
          child: SingleChildScrollView( // Agar keyboard tidak menutupi input
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch, // Biar field melebar
              children: [
                // Logo atau ikon aplikasi
                Icon(
                  Icons.eco,
                  size: 100,
                  color: Colors.green,
                ),
                const SizedBox(height: 40),

                // Field Email/Username
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email atau Username',
                    hintText: 'Masukkan email atau username Anda',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    prefixIcon: Icon(Icons.person),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),

                // Field Password
                TextField(
                  controller: _passwordController,
                  obscureText: true, // Untuk menyembunyikan password
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    hintText: 'Masukkan password Anda',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 30),

                // Tombol Login
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implementasi logika autentikasi di sini
                    // Untuk lomba, kita simulasikan login berhasil dan langsung navigasi ke HomeScreen
                    print('Email: ${_emailController.text}');
                    print('Password: ${_passwordController.text}');

                    // Navigasi ke HomeScreen dan hapus semua route sebelumnya (agar tidak bisa kembali ke Login)
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 20),

                // Opsional: Tombol daftar atau lupa password
                TextButton(
                  onPressed: () {
                    // TODO: Navigasi ke halaman daftar atau lupa password
                    print('Daftar Akun atau Lupa Password ditekan!');
                  },
                  child: Text(
                    'Belum punya akun? Daftar di sini',
                    style: TextStyle(color: Colors.green[700]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}