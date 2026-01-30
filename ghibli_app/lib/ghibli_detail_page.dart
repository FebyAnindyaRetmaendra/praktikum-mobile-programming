import 'package:flutter/material.dart';
import 'ghibli_film.dart';

class GhibliDetailPage extends StatelessWidget {
  final GhibliFilm film;

  const GhibliDetailPage({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(film.title), // Menampilkan judul film di AppBar [cite: 255]
      ),
      body: SingleChildScrollView( // Memungkinkan halaman di-scroll jika konten panjang 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Menampilkan poster film berukuran besar [cite: 247, 265]
            Image.network(
              film.image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Menampilkan Judul Film [cite: 247, 255]
                  Text(
                    film.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Menampilkan Sutradara dan Tahun Rilis [cite: 247, 256]
                  Text(
                    '${film.director} • ${film.releaseDate}',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 16),
                  // Menampilkan Deskripsi Lengkap [cite: 247, 256]
                  Text(
                    film.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}