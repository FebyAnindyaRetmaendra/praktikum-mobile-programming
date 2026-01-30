import 'package:flutter/material.dart';
import 'ghibli_home_page.dart'; // Pastikan nama file ini sesuai dengan file halaman utama Anda

void main() {
  runApp(const GhibliApp());
}

class GhibliApp extends StatelessWidget {
  const GhibliApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Studio Ghibli App',
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug di pojok kanan
      theme: ThemeData(
        primarySwatch: Colors.green, // Mengatur warna tema utama seperti di kode awal Anda
        useMaterial3: true,         // Menggunakan desain Material 3 yang lebih modern
      ),
      home: GhibliHomePage(), // Memanggil halaman utama yang berisi daftar grid film
    );
  }
}